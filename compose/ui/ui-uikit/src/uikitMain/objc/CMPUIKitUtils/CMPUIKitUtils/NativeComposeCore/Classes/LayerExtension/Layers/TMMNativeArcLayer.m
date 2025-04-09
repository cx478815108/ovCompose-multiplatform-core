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
