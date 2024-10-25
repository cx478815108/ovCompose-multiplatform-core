//
//  TMMNativeArcLayer.h
//  CMPUIKitUtils
//
//  Created by 三水 on 2024/10/18.
//
#import <UIKit/UIKit.h>

#ifndef TMMNativeArcLayer_h
#define TMMNativeArcLayer_h

@interface TMMNativeArcLayer : CALayer

@property (nonatomic, assign) CGFloat width;
@property (nonatomic, assign) CGFloat height;
@property (nonatomic, assign) CGFloat startAngle;
@property (nonatomic, assign) CGFloat sweepAngle;
@property (nonatomic, assign) BOOL useCenter;
@property (nonatomic, strong) UIColor *color;
@property (nonatomic, assign) CGFloat strokeWidth;

/// 以画笔的外边缘紧贴画布
- (void)updateArc:(CGFloat)width
           height:(CGFloat)height
       startAngle:(CGFloat)startAngle
       sweepAngle:(CGFloat)sweepAngle
        useCenter:(BOOL)useCenter
            color:(UIColor *)color
      strokeWidth:(CGFloat)strokeWidth;

@end


#endif /* TMMNativeArcLayer_h */
