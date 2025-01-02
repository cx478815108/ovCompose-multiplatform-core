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
#import "TMMComposeNativeColorFilter.h"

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

- (void)setColorFilter:(TMMComposeNativeColorFilter *)paintColorFilter {
    if (paintColorFilter == nil) {
        _colorFilter = nil;
        return;
    }
    switch (paintColorFilter.type) {
        case TMMNativeColorFilterTypeBlend:
        case TMMNativeColorFilterTypeMatrix:
        case TMMNativeColorFilterTypeLighting:
            if (!_colorFilter) {
                _colorFilter = [[TMMComposeNativeColorFilter alloc] init];
            }
            [_colorFilter setColorFilterInfo:paintColorFilter];
            break;
        default:
            _colorFilter = nil;
            break;
    }
}

- (void)prepareForReuse {
    [self removeFromSuperlayer];
    if (_pictureRecorder != NULL) {
        TMMPictureRecorderPrepareForReuse(_pictureRecorder);
    }
    _translateX = 0;
    _translateY = 0;
    _blurRadius = 0;
    _colorFilter = nil;
    _blurFilter = nil;
    [_paint prepareForReuse];
    self.shadowColor = [UIColor clearColor].CGColor;
    self.shadowRadius = 0;
    self.shadowOpacity = 0;
    self.shadowPath = NULL;
    self.anchorPoint = CGPointMake(0.5, 0.5);
    self.transform = CATransform3DIdentity;
    self.position = CGPointZero;
    self.cornerRadius = 0;
    self.mask = nil;
    NSArray <TMMComposeAdaptivedCanvasLayer *> *sublayers = self.sublayers;
    for (NSInteger i = sublayers.count - 1; i >= 0; i--) {
        [sublayers[i] removeFromSuperlayer];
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
    _pictureRecorder = NULL;
}

@end
