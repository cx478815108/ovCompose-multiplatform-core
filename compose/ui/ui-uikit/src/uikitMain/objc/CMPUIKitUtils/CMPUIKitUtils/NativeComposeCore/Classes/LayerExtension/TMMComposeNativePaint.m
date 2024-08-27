//
//  TMMComposeNativePaint.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/20.
//

#import "TMMComposeNativePaint.h"

@interface TMMComposeNativePaint()
@property (nonatomic, strong) UIColor *cacheColor;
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

@end
