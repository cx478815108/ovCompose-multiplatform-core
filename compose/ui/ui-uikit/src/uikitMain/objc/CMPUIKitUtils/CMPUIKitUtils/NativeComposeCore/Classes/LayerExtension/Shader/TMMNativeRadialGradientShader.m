//
//  TMMNativeRadialGradientShader.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import "TMMNativeRadialGradientShader.h"
#import "TMMDrawUtils.h"

@interface TMMNativeRadialGradientShader()
@property (nonatomic, strong, readwrite) NSMutableArray <id> *colors;
@property (nonatomic, strong) NSMutableArray <NSNumber *> *privateColorStops;
@end

@implementation TMMNativeRadialGradientShader

- (void)setCenter:(float)centerX centerY:(float)centerY {
    _center = CGPointMake(centerX, centerY);
}

- (void)setRadius:(float)radius {
    _radius = radius;
}

- (void)addColor:(float)colorRed colorGreen:(float)colorGreen colorBlue:(float)colorBlue colorAlpha:(float)colorAlpha {
    /*
     clearColor has a black color channel with an alpha of 0
     see: https://stackoverflow.com/questions/24882361/ios-white-to-transparent-gradient-layer-is-gray
     */
    if (colorRed <= 0 && colorGreen <= 0 && colorBlue <= 0 && colorAlpha <= 0) {
        [self.colors addObject:(id)[[UIColor whiteColor] colorWithAlphaComponent:0].CGColor];
    } else {
        UIColor *color = [UIColor colorWithRed:colorRed green:colorGreen blue:colorBlue alpha:colorAlpha];
        [self.colors addObject:(id)color.CGColor];
    }
}

- (void)addColorStops:(float)colorStop {
    [self.privateColorStops addObject:@(colorStop)];
}

#pragma mark - getters
- (NSMutableArray<id> *)colors {
    if (_colors) {
        return _colors;
    }
    _colors = @[].mutableCopy;
    return _colors;
}

- (NSMutableArray<NSNumber *> *)privateColorStops {
    if (_privateColorStops) {
        return _privateColorStops;
    }
    _privateColorStops = @[].mutableCopy;
    return _privateColorStops;
}

- (NSArray<NSNumber *> *)colorStops {
    return _privateColorStops;
}

- (uint64_t)propertyHash {
    CGFloat floats[6] = {
        (CGFloat)_tileMode,
        _center.x,
        _center.y,
        _radius,
        TMMComposeCoreHashNSArray(_colors),
        TMMComposeCoreHashNSArray(_privateColorStops)
    };
    return TMMFNVHash(floats, sizeof(floats));
}

@end
