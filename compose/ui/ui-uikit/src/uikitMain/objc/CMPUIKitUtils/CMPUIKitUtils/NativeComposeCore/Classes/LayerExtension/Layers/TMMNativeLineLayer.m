//
//  TMMNativeLineLayer.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/19.
//

#import "TMMNativeLineLayer.h"
#import "TMMComposeNativePath.h"
#import "TMMDrawUtils.h"
#import "CALayer+TMMLookInSupport.h"

@interface TMMNativeLineLayer()
@property (nonatomic, assign, readonly) CGFloat density;
@end

@implementation TMMNativeLineLayer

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

- (void)drawWithPointX1:(CGFloat)pointX1
                pointY1:(CGFloat)pointY1
                pointX2:(CGFloat)pointX2
                pointY2:(CGFloat)pointY2
              lineWidth:(CGFloat)lineWidth
              lineColor:(UIColor *)lineColor
              strokeCap:(TMMNativeDrawStrokeCap)strokeCap {
    const CGFloat scaledWidth = lineWidth / _density;
    const CGFloat strokeRadius = scaledWidth / 2;
    // 起始和终点位置也需要计算相对于x/y的值
    const CGFloat startPointX = (pointX1 - MIN(pointX1, pointX2)) / _density;
    const CGFloat startPointY = (pointY1 - MIN(pointY1, pointY2)) / _density;
    const CGFloat endPointX = (pointX2 - MIN(pointX1, pointX2)) / _density;
    const CGFloat endPointY = (pointY2 - MIN(pointY1, pointY2)) / _density;

    UIBezierPath *path = [UIBezierPath bezierPath];
    [path moveToPoint:CGPointMake(startPointX, startPointY)];
    [path addLineToPoint:CGPointMake(endPointX, endPointY)];
    self.path = [path CGPath];
    self.strokeColor = lineColor.CGColor;
    self.lineWidth = scaledWidth;
    switch (strokeCap) {
        case TMMNativeDrawStrokeCapRound:
            self.lineCap = kCALineCapRound;
            break;
        case TMMNativeDrawStrokeCapButt:
            self.lineCap = kCALineCapButt;
            break;
        case TMMNativeDrawStrokeCapSquare:
            self.lineCap = kCALineCapSquare;
        default:
            self.lineCap = kCALineCapButt;
            break;
    }
}

#pragma mark - lookin debug
- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"Line",
    };
}

@end
