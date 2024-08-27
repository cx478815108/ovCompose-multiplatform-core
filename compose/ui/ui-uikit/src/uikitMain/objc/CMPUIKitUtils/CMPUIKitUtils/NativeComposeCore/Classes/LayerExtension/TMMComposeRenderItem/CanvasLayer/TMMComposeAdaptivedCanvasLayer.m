//
//  TMMComposeAdaptivedCanvasLayer.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/9.
//

#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMNativePictureRecorder.h"
#import "TMMNativeComposeAdaptivedCanvas.h"
#import "TMMGaussianBlurFilter.h"

/// 高斯模糊有效的最小半径
static float const gBlurMinimumRadius = 0.001;

@interface TMMComposeAdaptivedCanvasLayer()
@property (nonatomic, assign, readwrite) TMMPictureRecorderRef pictureRecorder;
@property (nonatomic, strong, readwrite) TMMComposeNativePaint *paint;
@end

@implementation TMMComposeAdaptivedCanvasLayer

- (TMMPictureRecorderRef)pictureRecorder {
    if (_pictureRecorder) {
        return _pictureRecorder;
    }
    _pictureRecorder = TMMPictureRecorderCreate();
    return _pictureRecorder;
}

- (TMMComposeNativePaint *)paint {
    if (_paint) {
        return _paint;
    }
    _paint = [[TMMComposeNativePaint alloc] init];
    return _paint;
}

- (void)setBlurRadius:(CGFloat)blurRadius {
    _blurRadius = blurRadius;
    if (blurRadius > gBlurMinimumRadius) {
        if (!_blurFilter) {
            _blurFilter = [[TMMGaussianBlurFilter alloc] init];
        }
        _blurFilter.blurRadius = blurRadius;
    } else {
        _blurFilter = nil;
    }
}

#pragma mark - lookin debug
- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"Layer",
        @"properties" : @[
            @{
                @"title" : @"Layer",
                @"valueType" : @"string", // 固定为这个就行
                @"section" : @"Layer 信息",
                @"value" : [NSString stringWithFormat:@"%@", self]
            }
        ]
    };
}

- (void)dealloc {
    TMMPictureRecorderRelease(_pictureRecorder);
}

@end
