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

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeAdaptivedCanvasLayer;
@class TMMNativeDrawingCommand;

typedef void *TMMPictureRecorderRef;
typedef void(^TMMDrawingLayerUpdateBlock)(TMMComposeAdaptivedCanvasLayer *hostingLayer, __kindof CALayer *layerForDrawing);

/// 创建一个 C++ 的 PictureRecorder
FOUNDATION_EXTERN TMMPictureRecorderRef TMMPictureRecorderCreate(void);

/// 释放通过 TMMPictureRecorderCreate 创建一个的 PictureRecorder
FOUNDATION_EXTERN void TMMPictureRecorderRelease(TMMPictureRecorderRef ref);

/// 当前 Canvas Save 操作
/// - Parameters:
///   - ref: TMMPictureRecorderCreate 创建的对象
///   - layer: 当前的画布 layer
FOUNDATION_EXTERN void TMMPictureRecorderSave(TMMPictureRecorderRef ref, TMMComposeAdaptivedCanvasLayer *layer);

/// 当前 Canvas Restore 操作
/// - Parameters:
///   - ref: TMMPictureRecorderCreate 创建的对象
///   - layer: 当前的画布 layer
FOUNDATION_EXTERN void TMMPictureRecorderRestore(TMMPictureRecorderRef ref, TMMComposeAdaptivedCanvasLayer *layer);

/// 让 TMMPictureRecorderRef 开始录制
/// - Parameters:
///   - ref: TMMPictureRecorderCreate 创建的对象
///   - layer: 当前的画布 layer
FOUNDATION_EXTERN void TMMPictureRecorderFinishRecording(TMMPictureRecorderRef ref, TMMComposeAdaptivedCanvasLayer *layer);

/// 让 TMMPictureRecorderRef 准备复用
/// - Parameter ref: TMMPictureRecorderCreate 创建的对象
FOUNDATION_EXTERN void TMMPictureRecorderPrepareForReuse(TMMPictureRecorderRef ref);

/// 让 TMMPictureRecorderRef 停止录制
/// - Parameters:
///   - ref: TMMPictureRecorderCreate 创建的对象
///   - layer: 当前的画布 layer
FOUNDATION_EXTERN void TMMPictureRecorderStartRecording(TMMPictureRecorderRef ref);

/// 在 TMMPictureRecorderRef 上添加一个绘制命令
/// - Parameters:
///   - ref: TMMPictureRecorderRef
///   - drawingType: 绘制的命令的类型
///   - updateHash: 参数的更新的 has3
///   - update: 更新 layer 的 block
FOUNDATION_EXTERN void TMMPictureRecorderAddCommand(TMMPictureRecorderRef ref,
                                                    TMMNativeDrawingType drawingType,
                                                    uint64_t updateHash,
                                                    _Nullable TMMDrawingLayerUpdateBlock update);

/// 在 TMMPictureRecorderRef 上添加一个绘制命令
/// - Parameters:
///   - ref: TMMPictureRecorderRef
///   - layer: 外部传入的 layer 通常是 Kotlin 侧传入的
///   - update: 更新 layer 的 block
FOUNDATION_EXTERN void TMMPictureRecorderAddDrawLayerCommand(TMMPictureRecorderRef ref,  CALayer *layer, _Nullable TMMDrawingLayerUpdateBlock update);

/// 获取指定位置的 TMMNativeDrawingCommand，目前开放给单测使用
/// - Parameters:
///   - ref: TMMPictureRecorderRef
///   - index: 索引的位置
FOUNDATION_EXPORT TMMNativeDrawingCommand *TMMPictureRecorderGetCommandAtIndex(TMMPictureRecorderRef ref, NSInteger index);

NS_ASSUME_NONNULL_END
