//
//  TMMNativeLineGradientLayer.h
//  CMPUIKitUtils
//
//  Created by 闫文静 on 2025/3/17.
//

#import <QuartzCore/QuartzCore.h>
#import "TMMNativeLinearGradientShader.h"

NS_ASSUME_NONNULL_BEGIN

@interface TMMNativeLineGradientLayer : CAGradientLayer

/// 绘制渐变色 Line
/// - Parameters:
///   - pointX1: 起始点 x1，注意这里没有除以 density 直接来自于 compose
///   - pointY1: 起始点 y1，注意这里没有除以 density 直接来自于 compose
///   - pointX2: 结束点 x2，注意这里没有除以 density 直接来自于 compose
///   - pointY2: 结束点 y2，注意这里没有除以 density 直接来自于 compose
///   - lineWidth: 线的宽度
///   - shader: 线性渐变的 shader
///   - strokeCap: strokeCap 类型
- (void)drawWithPointX1:(CGFloat)pointX1
                pointY1:(CGFloat)pointY1
                pointX2:(CGFloat)pointX2
                pointY2:(CGFloat)pointY2
              lineWidth:(CGFloat)lineWidth
                 shader:(TMMNativeLinearGradientShader *)shader
              strokeCap:(TMMNativeDrawStrokeCap)strokeCap;

@end

NS_ASSUME_NONNULL_END
