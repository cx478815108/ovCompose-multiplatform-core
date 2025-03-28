//
//  UIView+TMMComposeRenderReuseUtils.h
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/12/25.
//

#import <UIKit/UIKit.h>
#import "ITMMCanvasViewProxy.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMCanvasViewProxy;

/// 从复用池中获取一个 proxy
/// - Parameter reusePoolPtr: 复用池指针
FOUNDATION_EXTERN id <ITMMCanvasViewProxy> _Nonnull TMMCanvasViewProxyDequeFromReusePool(intptr_t reusePoolPtr);

/// 将 proxy 放入复用池
/// - Parameter proxy: TMMCanvasViewProxy
/// - Parameter reusePoolPtr: 复用池指针
FOUNDATION_EXTERN void TMMCanvasViewProxyEnqueToReusePool(id <ITMMCanvasViewProxy> _Nonnull proxy, intptr_t reusePoolPtr);

/// 创建一个当前场景下的 ComposeScene 的 Native 对象复用池
FOUNDATION_EXTERN intptr_t TMMNativeCreateComposeSceneReusePool(void);

/// 释放当前场景下的 ComposeScene 的 Native 对象复用池
/// - Parameter reusePoolPtr: 复用池指针
FOUNDATION_EXTERN void TMMNativeReleaseComposeSceneReusePool(intptr_t reusePoolPtr);

NS_ASSUME_NONNULL_END
