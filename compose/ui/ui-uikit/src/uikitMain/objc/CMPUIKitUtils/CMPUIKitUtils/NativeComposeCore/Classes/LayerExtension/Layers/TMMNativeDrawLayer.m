//
//  TMMNativeRoundRectLayer.m
//  NativeComposeCore
//
//  Created by 加淼 on 2024/7/31.
//

#import "TMMNativeDrawLayer.h"
#import "TMMComposeNativePath.h"
#import "TMMDrawUtils.h"

@interface TMMNativeDrawLayer()
@property (nonatomic, strong) NSArray <NSNumber *> *points;
@property (nonatomic, assign) float strokeSize;
@property (nonatomic, strong) UIColor *color;
@property (nonatomic, assign) TMMNativeDrawStrokeCap strokeCap;
@end


@implementation TMMNativeDrawLayer

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)updatePoints:(NSArray <NSNumber *> *)points
          strokeSize:(float) strokeSize
               color:(UIColor *)color
           strokeCap:(TMMNativeDrawStrokeCap)strokeCap {
    
    self.points = points;
    self.strokeSize = strokeSize;
    self.color = color;
    self.strokeCap = strokeCap;
}

- (void)drawInContext:(CGContextRef)ctx {

    if (self.color != NULL) {
        CGContextSetFillColorWithColor(ctx, self.color.CGColor);
    }
    
    const CGFloat density = TMMComposeCoreDeviceDensity();

    for (NSUInteger i = 0; (i < self.points.count) && (i + 1 < self.points.count); i += 2) {
        CGRect rect = CGRectMake(
                self.points[i].floatValue / density,
                self.points[i + 1].floatValue / density,
                self.strokeSize / density,
                self.strokeSize / density
        );
        handleDrawPoint(self.strokeCap, ctx, rect);
    }
}

void handleDrawPoint(TMMNativeDrawStrokeCap strokeCap, CGContextRef ctx, CGRect rect) {
    switch (strokeCap) {
        case TMMNativeDrawStrokeCapRound:
            CGContextFillEllipseInRect(ctx, rect);
            break;
        case TMMNativeDrawStrokeCapButt:
        case TMMNativeDrawStrokeCapSquare:
            CGContextFillRect(ctx, rect);
            break;
    }
}

@end
