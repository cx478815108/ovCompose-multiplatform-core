//
//  UIImage+TMMBlendMode.h
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/11/20.
//

#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

@interface UIImage (TMMBlendMode)

- (UIImage *)tmmcompose_imageWithTintColor:(UIColor *)tintColor blendMode:(TMMNativeDrawBlendMode)blendMode;

@end

NS_ASSUME_NONNULL_END
