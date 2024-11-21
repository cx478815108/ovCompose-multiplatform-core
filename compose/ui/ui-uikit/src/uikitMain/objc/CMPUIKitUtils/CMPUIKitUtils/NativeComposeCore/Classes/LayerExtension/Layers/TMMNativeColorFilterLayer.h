//
//  TMMNativeColorFilterLayer.h
//  CMPUIKitUtils
//
//  Created by 陈雄 on 2024/11/20.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativeColorFilter;
@class TMMGaussianBlurFilter;

@interface TMMNativeColorFilterLayer : CALayer

- (void)updateColorFilter:(TMMComposeNativeColorFilter *)colorFiler
               blurFilter:(TMMGaussianBlurFilter *)blurFilter
              renderImage:(CGImageRef)renderImage;

@end

NS_ASSUME_NONNULL_END
