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

#import "TMMNativeDrawingCommand.h"
#import "TMMDrawUtils.h"
#import "CALayer+TMMUtils.h"
#import "CALayer+TMMLookInSupport.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMNativeDrawingLayerClass.h"

@interface TMMNativeDrawingCommand()
@property (nonatomic, strong) Class layerClass;
@property (nonatomic, strong) CALayer *layerFromCreated;
@property (nonatomic, strong) CALayer *layerFromOutside;
@property (nonatomic, strong) NSNumber *diffIdentifierNumber;
@end

@implementation TMMNativeDrawingCommand

+ (instancetype)commandWithSequenceId:(NSInteger)sequenceId
                          drawingType:(TMMNativeDrawingType)drawingType
                           layerClass:(Class)layerClass
                           updateHash:(uint64_t)updateHash
                          updateBlock:(TMMDrawCommandUpdateBlock)updateBlock {
    TMMNativeDrawingCommand *command = [[TMMNativeDrawingCommand alloc] init];
    command->_drawingType = drawingType;
    command->_layerClass = layerClass;
    command->_sequenceId = sequenceId;
    command->_updateHash = updateHash;
    command->_updateBlock = updateBlock;
    return command;
}

+ (instancetype)commandWithSequenceId:(NSInteger)sequenceId
                          drawingType:(TMMNativeDrawingType)drawingType
                                layer:(CALayer *)layer
                           updateHash:(uint64_t)updateHash
                          updateBlock:(nullable TMMDrawCommandUpdateBlock)updateBlock {
    TMMNativeDrawingCommand *command = [[TMMNativeDrawingCommand alloc] init];
    command->_layerClass = [layer class];
    command->_drawingType = drawingType;
    command->_layerFromOutside = layer;
    command->_sequenceId = sequenceId;
    command->_updateHash = updateHash;
    command->_updateBlock = updateBlock;
    return command;
}

#pragma mark - public
- (void)updateWithCommand:(TMMNativeDrawingCommand *)newCommand {
    if (_updateHash != newCommand.updateHash) {
        _drawingType = newCommand.drawingType;
        _updateHash = newCommand.updateHash;
        _updateBlock = newCommand.updateBlock;
        _layerClass = newCommand.layerClass;
        _layerFromOutside = newCommand.layerFromOutside;
        _diffIdentifierNumber = nil;
    }
}

- (CALayer *)layerForRendering {
    CALayer *layer = _layerFromCreated ?: _layerFromOutside;
    if (!layer) {
        layer = TMMCALayerCreateWithoutImplicitAnimations(_layerClass);
        _layerFromCreated = layer;
    }
    return layer;
}

- (void)triggerUpdate:(TMMComposeAdaptivedCanvasLayer *)hostingLayer {
    CALayer *layerForDrawing = [self layerForRendering];
    layerForDrawing.hidden = NO;
    if (_updateBlock) {
        _updateBlock(hostingLayer, layerForDrawing);
    }
#ifdef DEBUG
    NSString *debugTitle = NSStringFromTMMNativeDrawingType(_drawingType);
    [layerForDrawing tmmcompose_setDebugTitle:debugTitle];
#endif
}

- (void)dispose:(CALayer *)hostingLayer {
    [self removeDrawingLayer:hostingLayer];
}

- (Class)layerClass {
    return _layerClass ?: [_layerFromOutside class];
}

#pragma mark - TMMAnyItemDiffable
- (NSUInteger)diffIdentifier {
    if (_diffIdentifierNumber) {
        return [_diffIdentifierNumber unsignedIntegerValue];
    }
    NSUInteger diffIdentifier = 0;
    if (_drawingType != TMMNativeDrawingTypeDrawLayer) {
        NSInteger data[2] = { _drawingType, _sequenceId };
        diffIdentifier = TMMFNVHash(data, sizeof(data));
    } else {
        diffIdentifier = [_layerFromOutside hash];
    }
    _diffIdentifierNumber = @(diffIdentifier);
    return diffIdentifier;
}

- (BOOL)isEqualToDiffableObject:(TMMNativeDrawingCommand *)object {
    return _drawingType == object.drawingType
        && _sequenceId == object.sequenceId
        && _updateHash == object.updateHash;
}

#pragma mark - private
- (void)removeDrawingLayer:(CALayer *)hostingLayer {
    // TODO 进入全局缓存池
    CALayer *layerForDrawing = _layerFromCreated ?: _layerFromOutside;
    /*
     hidden 的速度要快于 removeFromSuperlayer
     当前 hidden 的 layer 可能是通过 PictureRecorder 的 addDrawLayerCommand 添加的 layer，
     这种类型如果在 diff 的过程中发生 TMMNativeDrawingCommand 被删除的操作，则会调用到这里然后 layer 被置为 hidden。
     虽此时 TMMNativeDrawingCommand 会执行 dealloc ，但 addDrawLayerCommand 传入的 layer 是在 Kt 侧持有的，本身并不会被回收。
     在 Modifer.alpha 变化的时候，layer 会给到新的 TMMNativeDrawingCommand 去展示，但是此时 layer 被 hidden 了，因此需要在
     TMMNativeDrawingCommand 的对应的构造方法中置为 YES
     */
    
    /**
     即使 hidden 要快于 removeFromSuperlayer 但是会导致 crash ... 详细过程参见
     https://doc.weixin.qq.com/doc/w3_AP4A4QYkACkxKlHmXN2QpCTt7ZpSd?scode=AJEAIQdfAAojV6TBrvAP4A4QYkACk&isEnterEdit=1
     */
    if (layerForDrawing.superlayer != hostingLayer) {
        /*
         经过日志查看和 UI 验证，当前的 layer 可能在diff 的时候，已经被添加到其他的 layer 上了用作展示
         因此这里需要判断，如果当前 diff的容器layer(hostingLayer) 需要删除掉的 layer 的父节点不是自己则不能移除
         */
        return;
    }
    if (layerForDrawing.delegate) {
        UIView *view = (UIView *)layerForDrawing.delegate;
        [view removeFromSuperview];
    }
    [layerForDrawing removeFromSuperlayer];
}

@end
