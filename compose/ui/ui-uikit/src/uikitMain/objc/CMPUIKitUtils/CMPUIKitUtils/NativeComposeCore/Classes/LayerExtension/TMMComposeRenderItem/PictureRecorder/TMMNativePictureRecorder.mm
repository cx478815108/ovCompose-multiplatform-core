/*
 * Tencent is pleased to support the open source community by making tvCompose available.
 * Copyright (C) 2025 THL A29 Limited, a Tencent company. All rights reserved.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */


#import "TMMNativePictureRecorder.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMDrawUtils.h"
#import "TMMNativeDrawingCommand.h"
#import "TMMNativeDrawingLayerClass.h"
#import "TMMAnyItemDiffable.h"
#import <stack>
#import <vector>

typedef TMMNativeDrawingCommand <TMMAnyItemDiffable> * TMMDiffableCommand;

/**
 save()
 时刻 1：修改 translate
 save()    // 此刻保存的是时刻 1的值，也就是最新的节点
 时刻 2：修改 translate
 时刻 3：修改 translate
 pop()
 时刻 4 读取 translate // 这里应该就是时刻 1 的  translate，也就是恢复到最新的节点上的值
 pop()
 */
class SaveStack {
public:
    SaveStack() {
        // 通过测试得出的经验数字 4
        stack.reserve(4);
    }
    
    void push(TMMComposeAdaptivedCanvasLayer *layer) {
        SaveState newState;
        newState.transform = layer.transform;
        newState.translateX = layer.translateX;
        newState.translateY = layer.translateY;

        if (!stack.empty()) {
            newState.previousIndex = stack.size() - 1;
        }
        stack.push_back(std::move(newState));
    }
    
    void pop(TMMComposeAdaptivedCanvasLayer *layer) {
        if (!stack.empty()) {
            const SaveState& currentState = stack.back();
            // 恢复 layer 的属性
            layer.translateX = currentState.translateX;
            layer.translateY = currentState.translateY;
            layer.transform = currentState.transform;

            stack.pop_back();
        }
    }

private:
    struct SaveState {
        CATransform3D transform = CATransform3DIdentity;
        CGFloat translateX = 0;
        CGFloat translateY = 0;
        std::size_t previousIndex = 0;
    };
    
    std::vector<SaveState> stack;
};

#pragma mark -
struct RangeIndexs {
    NSInteger from;
    NSInteger to;
};

struct DiffResult {
    std::vector<NSInteger> deletsItems;
    std::vector<NSInteger> updatedItems;
    std::vector<NSInteger> insertItems;
    std::vector<RangeIndexs> movedItems;
    
    inline bool changed() const {
        return !insertItems.empty()
            || !updatedItems.empty()
            || !movedItems.empty()
            || !deletsItems.empty();
    }
    
    inline bool onlyInserts() const {
        return !insertItems.empty()
            && updatedItems.empty()
            && movedItems.empty()
            && deletsItems.empty();
    }
};

struct ListEntry {
    mutable int oldCounter = 0;
    mutable int newCounter = 0;
    mutable std::deque<NSInteger> oldIndexes;
    mutable bool updated = false;
    
    void reset() const {
        newCounter = 0;
        oldCounter = 0;
        updated = false;
        oldIndexes.clear();
    }
};

struct ListRecord {
    ListEntry* entry = nullptr;
    mutable NSInteger index = NSNotFound;
};

struct NodeEqual {
    bool operator()(NSUInteger a, NSUInteger b) const {
        return a == b;
    }
};

struct NodeHash {
    size_t operator()(NSUInteger n) const {
        return n;
    }
};

NS_INLINE void vectorCompact(std::vector<TMMNativeDrawingCommand *> &list) {
    list.erase(std::remove_if(list.begin(),
                              list.end(),
                              [](TMMNativeDrawingCommand *ptr) {
        return ptr == nil;
    }), list.end());
}

NS_INLINE DiffResult diffDrawCommands(std::unordered_map<NSUInteger, ListEntry, NodeHash, NodeEqual> &table,
                                      std::vector<TMMNativeDrawingCommand *> &oldArray,
                                      std::vector<TMMNativeDrawingCommand *> &newArray) {
    const NSInteger newCount = newArray.size();
    const NSInteger oldCount = oldArray.size();

    DiffResult diffResult;
    if (newCount == 0) {
        for (NSInteger i = 0; i< oldCount; i++) {
            diffResult.deletsItems.emplace_back(i);
        }
        return diffResult;
    }

    // if no old objects, everything from the newArray is inserted
    // take a shortcut and just build an insert-everything result
    if (oldCount == 0) {
        for (NSInteger i = 0; i< newCount; i++) {
            diffResult.insertItems.emplace_back(i);
        }
        return diffResult;
    }

    // symbol table uses the old/new array diffIdentifier as the key and IGListEntry as the value
    // using id<NSObject> as the key provided by https://lists.gnu.org/archive/html/discuss-gnustep/2011-07/msg00019.html
    for (const auto &pair : table) {
        const ListEntry &entry = pair.second;
        entry.reset();
    }

    // pass 1
    // create an entry for every item in the new array
    // increment its new count for each occurence
    std::vector<ListRecord> newResultsArray(newCount);
    for (NSInteger i = 0; i < newCount; i++) {
        NSUInteger key = [newArray[i] diffIdentifier];
        ListEntry &entry = table[key];
        entry.newCounter++;

        // add NSNotFound for each occurence of the item in the new array
        entry.oldIndexes.push_back(NSNotFound);

        // note: the entry is just a pointer to the entry which is stack-allocated in the table
        newResultsArray[i].entry = &entry;
    }

    // pass 2
    // update or create an entry for every item in the old array
    // increment its old count for each occurence
    // record the original index of the item in the old array
    // MUST be done in descending order to respect the oldIndexes stack construction
    std::vector<ListRecord> oldResultsArray(oldCount);
    for (NSInteger i = oldCount - 1; i >= 0; i--) {
        NSUInteger key = [oldArray[i] diffIdentifier];
        ListEntry &entry = table[key];
        entry.oldCounter++;

        // push the original indices where the item occurred onto the index stack
        entry.oldIndexes.push_back(i);

        // note: the entry is just a pointer to the entry which is stack-allocated in the table
        oldResultsArray[i].entry = &entry;
    }

    // pass 3
    // handle data that occurs in both arrays
    for (NSInteger i = 0; i < newCount; i++) {
        ListEntry *entry = newResultsArray[i].entry;
        const NSInteger originalIndex = entry->oldIndexes.back();
        entry->oldIndexes.pop_back();

        if (originalIndex < oldCount) {
            TMMNativeDrawingCommand *n = newArray[i];
            TMMNativeDrawingCommand *o = oldArray[originalIndex];
            if (n != o && ![n isEqualToDiffableObject:o]) {
                [o updateWithCommand:n];
                entry->updated = YES;
            }
        }
        if (originalIndex != NSNotFound
            && entry->newCounter > 0
            && entry->oldCounter > 0) {
            // if an item occurs in the new and old array, it is unique
            // assign the index of new and old records to the opposite index (reverse lookup)
            newResultsArray[i].index = originalIndex;
            oldResultsArray[originalIndex].index = i;
        }
    }

    // track offsets from deleted items to calculate where items have moved
    std::vector<NSInteger> deleteOffsets(oldCount), insertOffsets(newCount);
    NSInteger runningOffset = 0;

    // iterate old array records checking for deletes
    // incremement offset for each delete
    for (NSInteger i = 0; i < oldCount; i++) {
        deleteOffsets[i] = runningOffset;
        const ListRecord &record = oldResultsArray[i];
        if (record.index == NSNotFound) {
            diffResult.deletsItems.emplace_back(i);
            runningOffset++;
        }
    }

    // reset and track offsets from inserted items to calculate where items have moved
    runningOffset = 0;
    for (NSInteger i = 0; i < newCount; i++) {
        insertOffsets[i] = runningOffset;
        const ListRecord &record = newResultsArray[i];
        const NSInteger oldIndex = record.index;
        // add to inserts if the opposing index is NSNotFound
        if (oldIndex == NSNotFound) {
            diffResult.insertItems.emplace_back(i);
            runningOffset++;
        } else {
            // note that an entry can be updated /and/ moved
            if (record.entry->updated) {
                diffResult.updatedItems.emplace_back(oldIndex);
            }
            
            // calculate the offset and determine if there was a move
            // if the indexes match, ignore the index
            const NSInteger insertOffset = insertOffsets[i];
            const NSInteger deleteOffset = deleteOffsets[oldIndex];
            if ((oldIndex - deleteOffset + insertOffset) != i) {
                diffResult.movedItems.emplace_back((RangeIndexs){
                   .from = oldIndex,
                   .to = i,
                });
            }
        }
    }

    return diffResult;
}

NS_INLINE void applyDiffChanges(const DiffResult &diffResult,
                                TMMComposeAdaptivedCanvasLayer *hostingLayer,
                                NSMutableArray <CALayer *> *drawingLayers,
                                std::vector<TMMNativeDrawingCommand *> &oldArray,
                                std::vector<TMMNativeDrawingCommand *> &newArray,
                                std::vector<TMMNativeDrawingCommand *> &updatedCommands) {
    if (diffResult.onlyInserts() && oldArray.size() == 0) {
        oldArray.swap(newArray);
        return;
    }
    
    if (!diffResult.changed()) {
        return;
    }
    
    /**
     | 变化类型   | 位置数组                   | 记录的位置在哪个数组     |
     |----------------|---------------------------|------------------------------------|
     | insert         | [1, 4]                     | data from newArray           |
     | delete        | [1]                         | oldArray delete                  |
     | update       | [4]                         | oldArray update                 |
     | move         | [(from: 4, to: 2),      | from oldArray                    |
     |                   |  (from: 5, to: 3)]       | to newArray                       |
    */
    
    std::vector<TMMNativeDrawingCommand *> processArray(oldArray);
    
    const NSInteger deleteSize = diffResult.deletsItems.size();
    const NSInteger insertSize = diffResult.insertItems.size();
    const NSInteger moveSize = diffResult.movedItems.size();
    const NSInteger updateSize = diffResult.updatedItems.size();
    
    // 仅仅存在insert、delete、move 才会破坏原数组的顺序，因此需要拷贝
    NSArray <CALayer *> *oldLayers = nil;
    if (deleteSize > 0 || insertSize > 0 || moveSize > 0) {
        oldLayers = [drawingLayers copy];
    }
    
    /*
     ⚠️ 下面的 delete、insert、move、update，由 ArrayDiffTest.m
     经过所有单元测试的验证，100% 正确。
     后面所有的修改，请执行 ArrayDiffTest.m 里面所有的单元测试，务必保持 100% 通过
     */
    // 1. 处理 deleted items
    for (NSInteger i = 0; i < deleteSize; i++) {
        NSInteger removeIndex = diffResult.deletsItems[i];
        TMMNativeDrawingCommand *commandToBeDelete = processArray[removeIndex];
        [commandToBeDelete dispose:hostingLayer];
        processArray[removeIndex] = nullptr;
        [drawingLayers removeObject:[commandToBeDelete layerForRendering]];
    }
    vectorCompact(processArray);
    
    // 2. 处理 insertItem
    for (NSInteger i = 0; i < insertSize; i++) {
        NSInteger index = diffResult.insertItems[i];
        TMMNativeDrawingCommand *insertCommand = newArray[index];
        processArray.insert(processArray.begin() + index, insertCommand);
        [drawingLayers insertObject:[insertCommand layerForRendering] atIndex:index];
        updatedCommands.emplace_back(insertCommand);
    }

    // 3. 处理 movedItem
    for (NSInteger i = 0; i < moveSize; i++) {
        auto moveItem = diffResult.movedItems[i];
        processArray[moveItem.to] = oldArray[moveItem.from];
        drawingLayers[moveItem.to] = oldLayers[moveItem.from];
    }

    // 4. 处理 updatedItems
    if (moveSize != oldArray.size()) {
        for (NSInteger i = 0; i < updateSize; i++) {
            NSInteger updatedIndex = diffResult.updatedItems[i];
            TMMNativeDrawingCommand *updatedCommand = oldArray[updatedIndex];
            updatedCommands.emplace_back(updatedCommand);
        }
    } else {
        // 速度更快
        updatedCommands.insert(updatedCommands.begin(), oldArray.begin(), oldArray.end());
    }
    
    oldArray.swap(processArray);
}

/// 将 finalCommandList 、currentCommandList 等属性抽到单独的 struct 中，进行懒加载
/// 实验中发现较多的 PictureRecorder 甚至可以不用创建 PictureRecorderProps
struct PictureRecorderProps {
    std::vector<TMMNativeDrawingCommand *> finalCommandList;
    std::vector<TMMNativeDrawingCommand *> currentCommandList;
    NSMutableArray <CALayer *> *drawingLayers = @[].mutableCopy;
    std::unordered_map<NSUInteger, ListEntry, NodeHash, NodeEqual> diffReuseTable;
    std::array<NSInteger, TMMNativeDrawingTypeCount> sequenceTable;
    
    inline void prepareForReuse() {
        finalCommandList.clear();
        currentCommandList.clear();
        [drawingLayers removeAllObjects];
        diffReuseTable.clear();
        sequenceTable.fill(0);
    }
    
    inline void resetSequenceTable() {
        // 清空 sequenceTable
        sequenceTable.fill(0);
    }
    
    inline NSInteger allocSequenceId(TMMNativeDrawingType type) {
        return sequenceTable[type]++;
    }
};

#pragma mark -
struct PictureRecorder {
    void addDrawLayerCommand(TMMPictureRecorderRef ref,  CALayer *layer, _Nullable TMMDrawingLayerUpdateBlock update) {
#ifdef DEBUG
        intptr_t address = (intptr_t)layer;
        NSInteger count = drawLayerCountTable[address];
        count += 1;
        drawLayerCountTable[address] = count;
        NSCAssert(count < 2, @"当前组件暂时不支持同一个 layer 在多个区域进行绘制的能力");
#endif
        initPropsIfNeeded();
        NSInteger sequenceId = props->allocSequenceId(TMMNativeDrawingTypeDrawLayer);
        TMMNativeDrawingCommand *command = [TMMNativeDrawingCommand commandWithSequenceId:sequenceId
                                                                              drawingType:TMMNativeDrawingTypeDrawLayer
                                                                                    layer:layer 
                                                                               updateHash:[layer hash]
                                                                              updateBlock:update];
        props->currentCommandList.emplace_back(command);
    }
    
    void addCommand(TMMPictureRecorderRef ref, TMMNativeDrawingType drawingType, uint64_t updateHash, TMMDrawingLayerUpdateBlock update) {
        initPropsIfNeeded();
        Class layerClass = TMMDrawingLayerClassFromType(drawingType);
        NSInteger sequenceId = props->allocSequenceId(drawingType);
        TMMNativeDrawingCommand *command = [TMMNativeDrawingCommand commandWithSequenceId:sequenceId
                                                                              drawingType:drawingType
                                                                               layerClass:layerClass
                                                                               updateHash:updateHash
                                                                              updateBlock:update];
        props->currentCommandList.emplace_back(command);
    }
    
    inline void startRecording() {
#ifdef DEBUG
        drawLayerCountTable.clear();
#endif
    }
    
    void finishRecording(TMMComposeAdaptivedCanvasLayer *hostingLayer) {
        if (!props) {
            return;
        }
        
        // 清空 sequenceTable
        PictureRecorderProps &currentProps = *props;
        currentProps.resetSequenceTable();
        std::vector<TMMNativeDrawingCommand *> &finalCommandList = currentProps.finalCommandList;
        std::vector<TMMNativeDrawingCommand *> &currentCommandList = currentProps.currentCommandList;
        NSMutableArray <CALayer *> *drawingLayers = currentProps.drawingLayers;
        std::unordered_map<NSUInteger, ListEntry, NodeHash, NodeEqual> &diffReuseTable = currentProps.diffReuseTable;
        
        // 完全是新建的，不用走 diff 算法了，速度更快，这种 case 应该是最常见的，放在首位
        if (finalCommandList.empty() && !currentCommandList.empty()) {
            // 对于空数组 swap 非空数组，非空的会清空。
            finalCommandList.swap(currentCommandList);
            commitCommandsWithCollect(finalCommandList, hostingLayer, currentProps);
            return;
        }
        
        // step1: 进行 diff
        DiffResult diffResult = diffDrawCommands(diffReuseTable, finalCommandList, currentCommandList);

        if (!diffResult.changed()) {
            // 没有任何改变，也要对现有的 commands 进行清空，否则可能会导致下一次有多余的 command
            currentCommandList.clear();
            return;
        }
        
        // step2: 应用 diff
        std::vector<TMMNativeDrawingCommand *> updatedCommands;
        applyDiffChanges(diffResult, hostingLayer, drawingLayers, finalCommandList, currentCommandList, updatedCommands);
        currentCommandList.clear();
        
        // step3: 处理 command
        commitCommands(updatedCommands, hostingLayer, currentProps);
    }
    
    inline void save(TMMComposeAdaptivedCanvasLayer *hostingLayer) {
        saveStack.push(hostingLayer);
    }
    
    inline void restore(TMMComposeAdaptivedCanvasLayer *hostingLayer) {
        saveStack.pop(hostingLayer);
    }
    
    // 该方法只给单元测试使用，此处无需检查 props 是否未空
    TMMNativeDrawingCommand *commandAtIndex(NSInteger index) const {
        return props->finalCommandList[index];
    }
    
    void prepareForReuse() {
        saveStack = SaveStack();
        if (props) {
            props->prepareForReuse();
        }
    }
    
    ~PictureRecorder() {
        if (props) {
            delete props;
            props = nullptr;
        }
    }

private:
    
#ifdef DEBUG
    std::unordered_map<intptr_t, NSInteger> drawLayerCountTable;
#endif
    
    SaveStack saveStack;
    
    PictureRecorderProps *props = nullptr;
    
    inline void initPropsIfNeeded() {
        if (!props) {
            props = new PictureRecorderProps();
        }
    }

    inline void commitCommandsWithCollect(const std::vector<TMMNativeDrawingCommand *> &updatedCommands, TMMComposeAdaptivedCanvasLayer *hostingLayer, const PictureRecorderProps &props) const {
        collectDrawingLayers(updatedCommands, props);
        commitCommands(updatedCommands, hostingLayer, props);
    }
    
    inline void commitCommands(const std::vector<TMMNativeDrawingCommand *> &updatedCommands, TMMComposeAdaptivedCanvasLayer *hostingLayer, const PictureRecorderProps &props) const {
        hostingLayer.sublayers = props.drawingLayers;
        // apply diff 的过程已经对 drawRect 的 layer 做了正确的排序了
        for (NSInteger i = 0; i < updatedCommands.size(); i++) {
            TMMNativeDrawingCommand *command = updatedCommands[i];
            [command triggerUpdate:hostingLayer];
        }
    }
    
    inline void collectDrawingLayers(const std::vector<TMMNativeDrawingCommand *> &commands, const PictureRecorderProps &props) const {
        // 下面的过程已经对 drawRect 的 layer 做了正确的排序了
        for (NSInteger i = 0; i < commands.size(); i++) {
            TMMNativeDrawingCommand *command = commands[i];
            CALayer *layer = [command layerForRendering];
            [props.drawingLayers addObject:layer];
        }
    }
};

#pragma mark - publish
TMMPictureRecorderRef TMMPictureRecorderCreate(void) {
    return new PictureRecorder();
}

void TMMPictureRecorderRelease(TMMPictureRecorderRef ref) {
    if (ref) {
        PictureRecorder *recorder = (PictureRecorder *)ref;
        delete recorder;
    }
}

void TMMPictureRecorderPrepareForReuse(TMMPictureRecorderRef ref) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    recorder->prepareForReuse();
}

void TMMPictureRecorderSave(TMMPictureRecorderRef ref, TMMComposeAdaptivedCanvasLayer *layer) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    recorder->save(layer);
}

void TMMPictureRecorderRestore(TMMPictureRecorderRef ref, TMMComposeAdaptivedCanvasLayer *layer) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    recorder->restore(layer);
}

void TMMPictureRecorderFinishRecording(TMMPictureRecorderRef ref, TMMComposeAdaptivedCanvasLayer *layer) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    recorder->finishRecording(layer);
}

void TMMPictureRecorderStartRecording(TMMPictureRecorderRef ref) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    recorder->startRecording();
}

void TMMPictureRecorderAddCommand(TMMPictureRecorderRef ref, TMMNativeDrawingType drawingType, uint64_t updateHash, TMMDrawingLayerUpdateBlock update) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    recorder->addCommand(ref, drawingType, updateHash, update);
}

TMMNativeDrawingCommand *TMMPictureRecorderGetCommandAtIndex(TMMPictureRecorderRef ref, NSInteger index) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    return recorder->commandAtIndex(index);
}

void TMMPictureRecorderAddDrawLayerCommand(TMMPictureRecorderRef ref,  CALayer *layer, _Nullable TMMDrawingLayerUpdateBlock update) {
    PictureRecorder *recorder = (PictureRecorder *)ref;
    return recorder->addDrawLayerCommand(ref, layer, update);
}
