//
//  TMMNativeCircleLayer.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/19.
//

#import "TMMNativeCircleLayer.h"
#import "TMMComposeNativePath.h"
#import "TMMDrawUtils.h"
#import "CALayer+TMMLookInSupport.h"

@interface TMMNativeCircleLayer()
@property (nonatomic, assign, readonly) CGFloat density;
@end

@implementation TMMNativeCircleLayer

- (instancetype)init {
    self = [super init];
    if (self) {
        _density = TMMComposeCoreDeviceDensity();
    }
    return self;
}

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)drawWithCenterX:(CGFloat)centerX
                centerY:(CGFloat)centerY
                 radius:(CGFloat)radius
             paintColor:(UIColor *)paintColor
             paintStyle:(TMMNativeDrawPaintingStyle)paintStyle
            strokeWidth:(CGFloat)strokeWidth {
    CGPoint center = CGPointMake(centerX / _density, centerY / _density);
    UIBezierPath *path = [UIBezierPath bezierPathWithArcCenter:center
                                                              radius:radius / _density
                                                          startAngle:0
                                                            endAngle:2 * M_PI
                                                           clockwise:YES];
    self.path = path.CGPath;
    CGColorRef clearColor = [UIColor clearColor].CGColor;
    self.strokeColor = clearColor;
    self.fillColor = clearColor;
    self.backgroundColor = clearColor;
    switch (paintStyle) {
        case TMMNativeDrawPaintingStyleFill:
            self.fillColor = [paintColor CGColor];
            break;
        case TMMNativeDrawPaintingStyleStroke:
            self.strokeColor = [paintColor CGColor];
            // 空心圆的宽度
            self.lineWidth = strokeWidth / _density;
            break;
        default:
            break;
    }
}

#pragma mark - lookin debug
- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"Circle",
    };
}

@end
