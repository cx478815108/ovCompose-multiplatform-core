//
//  TMMNativeLineLayer.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/19.
//

#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// Compose Canvas 绘制 Line 的 Layer
@interface TMMNativeLineLayer : CAShapeLayer

/// 绘制 Line
/// - Parameters:
///   - pointX1: 起始点 x1，注意这里没有除以 density 直接来自于 compose
///   - pointY1: 起始点 y1，注意这里没有除以 density 直接来自于 compose
///   - pointX2: 结束点 x2，注意这里没有除以 density 直接来自于 compose
///   - pointY2: 结束点 y2，注意这里没有除以 density 直接来自于 compose
///   - lineWidth: 线的宽度
///   - lineColor: 线的颜色
///   - strokeCap: strokeCap 类型
- (void)drawWithPointX1:(CGFloat)pointX1
                pointY1:(CGFloat)pointY1
                pointX2:(CGFloat)pointX2
                pointY2:(CGFloat)pointY2
              lineWidth:(CGFloat)lineWidth
              lineColor:(UIColor *)lineColor
              strokeCap:(TMMNativeDrawStrokeCap)strokeCap;

@end

NS_ASSUME_NONNULL_END
