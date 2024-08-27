//
//  TMMNativeComposeGradientLayer.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import <QuartzCore/QuartzCore.h>

NS_ASSUME_NONNULL_BEGIN

@class TMMNativeBasicShader;

@interface TMMNativeComposeGradientLayer : CAGradientLayer

- (void)applyShader:(TMMNativeBasicShader *)shader;

@end

NS_ASSUME_NONNULL_END
