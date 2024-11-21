//
//  TMMNativeColorFilterLayer.m
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/11/20.
//

#import "TMMNativeColorFilterLayer.h"
#import "TMMComposeNativeColorFilter.h"
#import "TMMGaussianBlurFilter.h"
#import "TMMDrawUtils.h"
#import "UIImage+TMMBlendMode.h"

@interface TMMNativeColorFilterLayer()
@property (nonatomic, strong) CALayer *maskImageLayer;
@end

@implementation TMMNativeColorFilterLayer

- (void)updateColorFilter:(TMMComposeNativeColorFilter *)colorFilter
               blurFilter:(TMMGaussianBlurFilter *)blurFilter
              renderImage:(CGImageRef)renderImage {
    // 处理最常见的 case，一般都是 darkMode 切换会出现
    if (colorFilter.blendMode == TMMNativeDrawBlendModeSrcIn && blurFilter == nil) {
        UIColor *tintColor = TMMComposeCoreMakeUIColorFromULong(colorFilter.colorValue);
        self.mask = self.maskImageLayer;
        self.backgroundColor = tintColor.CGColor;
        self.maskImageLayer.frame = self.bounds;
        self.maskImageLayer.contents = (__bridge id _Nullable)(renderImage);
    } else {
        // 再处理其他情况
        self.mask = nil;
        self.backgroundColor = [UIColor clearColor].CGColor;
        dispatch_async(dispatch_get_global_queue(0, 0), ^{
            UIColor *tintColor = TMMComposeCoreMakeUIColorFromULong(colorFilter.colorValue);
            UIImage *finalImage = [UIImage imageWithCGImage:renderImage];
            finalImage = [finalImage tmmcompose_imageWithTintColor:tintColor blendMode:colorFilter.blendMode];
            
            if (blurFilter && finalImage) {
                finalImage = [blurFilter filterImageWithImageRef:finalImage.CGImage];
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                self.contents = (__bridge id _Nullable)(finalImage.CGImage);
            });
        });
    }
}

- (CALayer *)maskImageLayer {
    if (_maskImageLayer) {
        return _maskImageLayer;
    }
    _maskImageLayer = [CALayer layer];
    return _maskImageLayer;
}

@end
