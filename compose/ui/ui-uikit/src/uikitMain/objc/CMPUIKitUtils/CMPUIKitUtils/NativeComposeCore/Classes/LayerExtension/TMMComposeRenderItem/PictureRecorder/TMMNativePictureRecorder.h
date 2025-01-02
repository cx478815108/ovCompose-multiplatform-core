//
//  TMMNativeDrawingDefines.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/29.
//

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
