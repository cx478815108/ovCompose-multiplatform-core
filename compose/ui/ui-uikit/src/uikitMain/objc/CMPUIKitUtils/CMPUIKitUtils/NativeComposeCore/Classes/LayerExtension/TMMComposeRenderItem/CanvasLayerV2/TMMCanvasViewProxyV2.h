//
//  TMMCanvasViewProxyV2.h
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/27.
//

#import "TMMCanvasViewProxy.h"
#import "TMMNativeComposeAdaptivedCanvas.h"
#import "ITMMCanvasViewProxy.h"

NS_ASSUME_NONNULL_BEGIN

/// 该类的作用是避免 Kt 侧主动直接持有 UIView 或 CALayer，隔离方便后续优化
@interface TMMCanvasViewProxyV2 : NSObject <ITMMCanvasViewProxy>

@end

NS_ASSUME_NONNULL_END
