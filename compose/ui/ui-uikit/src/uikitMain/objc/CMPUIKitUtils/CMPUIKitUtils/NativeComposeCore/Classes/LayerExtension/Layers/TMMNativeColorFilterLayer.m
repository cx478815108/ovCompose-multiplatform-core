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


#import "TMMNativeColorFilterLayer.h"
#import "TMMComposeNativeColorFilter.h"
#import "TMMGaussianBlurFilter.h"
#import "TMMDrawUtils.h"
#import "UIImage+TMMBlendMode.h"
#import "CALayer+TMMUtils.h"

@interface TMMNativeColorFilterLayer()
@property (nonatomic, strong) CALayer *maskImageLayer;
@end

@implementation TMMNativeColorFilterLayer

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)updateColorFilter:(TMMComposeNativeColorFilter *)colorFilter
               blurFilter:(TMMGaussianBlurFilter *)blurFilter
              renderImage:(CGImageRef)renderImage {
    
    // 最常见 case: colorFilter 和 colorFilter 均未设置的，直接使用原图展示
    if (colorFilter == nil && blurFilter == nil) {
        self.mask = nil;
        self.backgroundColor = [UIColor clearColor].CGColor;
        self.contents = (__bridge id _Nullable)(renderImage);
        return;
    }
    
    // 第二常见 case: 一般都是 darkMode 切换会出现
    if (colorFilter.blendMode == TMMNativeDrawBlendModeSrcIn && blurFilter == nil) {
        UIColor *tintColor = TMMComposeCoreMakeUIColorFromULong(colorFilter.colorValue);
        self.mask = self.maskImageLayer;
        self.backgroundColor = tintColor.CGColor;
        self.maskImageLayer.frame = self.bounds;
        self.maskImageLayer.contents = (__bridge id _Nullable)(renderImage);
        self.contents = nil;
        return;
    }
    
    // 最后处理其他 case
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        UIColor *tintColor = TMMComposeCoreMakeUIColorFromULong(colorFilter.colorValue);
        UIImage *originImage = [UIImage imageWithCGImage:renderImage];
        UIImage *finalImage = originImage;
        if (colorFilter && finalImage) {
            finalImage = [originImage tmmcompose_imageWithTintColor:tintColor blendMode:colorFilter.blendMode];
        }
        
        if (blurFilter && finalImage) {
            finalImage = [blurFilter filterImageWithImageRef:finalImage.CGImage];
        }
        if (!finalImage) {
            finalImage = originImage;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            self.mask = nil;
            self.backgroundColor = [UIColor clearColor].CGColor;
            self.contents = (__bridge id _Nullable)(finalImage.CGImage);
        });
    });
}

- (CALayer *)maskImageLayer {
    if (_maskImageLayer) {
        return _maskImageLayer;
    }
    _maskImageLayer = TMMCALayerCreateWithoutImplicitAnimations([CALayer class]);
    return _maskImageLayer;
}

@end
