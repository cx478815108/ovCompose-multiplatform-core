//
//  CALayer+CALayer_TMMUtils.h
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2024/8/29.
//

#import <QuartzCore/QuartzCore.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXTERN CALayer *TMMCALayerCreateWithoutImplicitAnimations(Class layerClass);
FOUNDATION_EXTERN OS_ALWAYS_INLINE CALayer *TMMCALayerCreateWithoutImplicitAnimationsV2(Class layerClass);

@interface CALayer (TMMUtils)

+ (CALayer *)tmm_Layer:(Class)layerClass withAnimations:(BOOL)implicitAnimations;

@end

NS_ASSUME_NONNULL_END
