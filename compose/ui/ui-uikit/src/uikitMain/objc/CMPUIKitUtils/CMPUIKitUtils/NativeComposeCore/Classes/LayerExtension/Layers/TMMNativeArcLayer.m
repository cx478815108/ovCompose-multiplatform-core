//
//  TMMNativeArcLayer.m
//  CMPUIKitUtils
//
//  Created by 三水 on 2024/10/18.
//

#import <Foundation/Foundation.h>
#import "TMMNativeArcLayer.h"
#import <UIKit/UIKit.h>

@implementation TMMNativeArcLayer

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)updateArc:(CGFloat)width
            height:(CGFloat)height
        startAngle:(CGFloat)startAngle
        sweepAngle:(CGFloat)sweepAngle
         useCenter:(BOOL)useCenter
             color:(UIColor *)color
       strokeWidth:(CGFloat)strokeWidth {
    self.width = width;
    self.height = height;
    self.startAngle = startAngle;
    self.sweepAngle = sweepAngle;
    self.useCenter = useCenter;
    self.color = color;
    self.strokeWidth = strokeWidth;
    [self setNeedsDisplay];
}

- (void)drawInContext:(CGContextRef)ctx {

    CGContextSaveGState(ctx);
    CGPoint center = CGPointMake(self.width / 2, self.height / 2);

    // Convert angles from degrees to radians
    CGFloat startAngleRad = self.startAngle * (M_PI / 180);
    CGFloat sweepAngleRad = self.sweepAngle * (M_PI / 180);

    CGContextSetStrokeColorWithColor(ctx, self.color.CGColor);

    CGFloat radius = (MIN(self.width, self.height) - self.strokeWidth) / 2.0;

    // Move to start point
    CGContextMoveToPoint(ctx, center.x + radius * cos(startAngleRad), center.y + radius * sin(startAngleRad));

    // Set the line width
    CGContextSetLineWidth(ctx, self.strokeWidth);

    // Add arc
    CGContextAddArc(ctx, center.x, center.y, radius, startAngleRad, startAngleRad + sweepAngleRad, 0);

    // Stroke the path
    CGContextStrokePath(ctx);

    CGContextRestoreGState(ctx);
}


@end
