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


#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"
#import "TMMAnyItemDiffable.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeAdaptivedCanvasLayer;

typedef void(^TMMDrawCommandUpdateBlock)(TMMComposeAdaptivedCanvasLayer *hostingLayer, __kindof CALayer *layerForDrawing);
typedef void(^TMMDrawCommandLayerRemoveBlock)(CALayer *layerForDrawing);

/// 描述一个绘制命令，主要用来对每一次的绘制做 Diff
@interface TMMNativeDrawingCommand : NSObject <TMMAnyItemDiffable>

/// 每一个命令绘制的序列 id
@property (nonatomic, assign, readonly) NSInteger sequenceId;

/// 绘制类型
@property (nonatomic, assign, readonly) TMMNativeDrawingType drawingType;

/// 当真的需要更新 layer 的时候，才会去回调这个 block，不需要使用 copy 策略
@property (nonatomic, strong, readonly) TMMDrawCommandUpdateBlock updateBlock;

/// 所有绘制参数的 hash
@property (nonatomic, assign, readonly) uint64_t updateHash;

+ (instancetype)new NS_UNAVAILABLE;
- (instancetype)init NS_UNAVAILABLE;

/// 创建 TMMNativeDrawingCommand 实例
/// - Parameters:
///   - sequenceId: 命令绘制的序列 id
///   - drawingType: 绘制类型
///   - layerClass: CALayer 的 Class
///   - updateHash: 当前参数的 hash，用于和上一次进行对比，如果不一样则进行 block 的回调
///   - updateBlock: TMMDrawCommandUpdateBlock
+ (instancetype)commandWithSequenceId:(NSInteger)sequenceId
                          drawingType:(TMMNativeDrawingType)drawingType
                           layerClass:(Class)layerClass
                           updateHash:(uint64_t)updateHash
                          updateBlock:(nullable TMMDrawCommandUpdateBlock)updateBlock;

/// 创建 TMMNativeDrawingCommand 实例
/// - Parameters:
///   - sequenceId: 命令绘制的序列 id
///   - drawingType: 绘制类型
///   - layer: 外部传入的 layer
///   - updateHash: 当前参数的 hash，用于和上一次进行对比，如果不一样则进行 block 的回调
///   - updateBlock: TMMDrawCommandUpdateBlock
+ (instancetype)commandWithSequenceId:(NSInteger)sequenceId
                          drawingType:(TMMNativeDrawingType)drawingType
                                layer:(CALayer *)layer
                           updateHash:(uint64_t)updateHash
                          updateBlock:(nullable TMMDrawCommandUpdateBlock)updateBlock;

/// 更新 newCommand
- (void)updateWithCommand:(TMMNativeDrawingCommand *)newCommand;

/// 如有必要则通过 updateBlock 回调更新
/// - Parameters:
///   - hostingLayer: 当前的宿主 layer
- (void)triggerUpdate:(TMMComposeAdaptivedCanvasLayer *)hostingLayer;

/// 获取需要渲染的 layer
- (CALayer *)layerForRendering;

/// diff 后有一些 Command 会被删除，需要调用这个，里面会移除多余的 layer
/// - Parameter hostingLayer: diff 的容器layer，此时 command 上的 layer 是孩子节点
- (void)dispose:(CALayer *)hostingLayer;

@end

NS_ASSUME_NONNULL_END
