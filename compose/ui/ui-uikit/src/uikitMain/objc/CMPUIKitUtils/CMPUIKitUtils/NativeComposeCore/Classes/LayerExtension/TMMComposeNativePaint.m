//
//  TMMComposeNativePaint.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/20.
//

#import "TMMComposeNativePaint.h"

@interface TMMComposeNativePaint()
@end

@implementation TMMComposeNativePaint

- (void)setColorValue:(uint64_t)colorValue {
    _colorValue = colorValue;
}

- (UIColor *)colorFromColorValue {
    return [UIColor colorWithRed:((_colorValue >> 48) & 0xff) / 255.0f
                           green:((_colorValue >> 40) & 0xff) / 255.0f
                            blue:((_colorValue >> 32) & 0xff) / 255.0f
                           alpha:((_colorValue >> 56) & 0xff) / 255.0f];
}

- (void)prepareForReuse {
    // 以下属性重设为 TMMComposeNativePaint 初始化时的属性值
    _alpha = 0.0f;
    _colorValue = 0;
    _blendMode = TMMNativeDrawBlendModeClear;
    _strokeWidth = 0;
    _strokeCap = TMMNativeDrawStrokeCapButt;
    _strokeJoin = TMMNativeDrawStrokeJoinMiter;
    _strokeWidth = 0;
    _shader = nil;
    _pathEffect = nil;
    _colorFilter = nil;
    _isAntiAlias = YES;
    _filterQuality = TMMNativeDrawFilterQualityNone;
}

@end
