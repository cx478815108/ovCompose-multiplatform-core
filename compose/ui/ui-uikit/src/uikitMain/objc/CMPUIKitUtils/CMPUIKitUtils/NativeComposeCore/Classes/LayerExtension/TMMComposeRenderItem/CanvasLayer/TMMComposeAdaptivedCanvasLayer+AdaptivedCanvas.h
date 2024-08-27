//
//  TMMComposeAdaptivedCanvasLayer+AdaptivedCanvas.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/19.
//

#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMNativeComposeAdaptivedCanvas.h"

NS_ASSUME_NONNULL_BEGIN

/// 专门处理对齐 Compose Canvas 的能力
@interface TMMComposeAdaptivedCanvasLayer (AdaptivedCanvas) <TMMNativeComposeAdaptivedCanvas>

@end

NS_ASSUME_NONNULL_END
