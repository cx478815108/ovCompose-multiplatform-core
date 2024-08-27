//
//  TMMNativeCircleLayer.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/19.
//

#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// Compose Canvas 绘制 Circle 的 Layer
@interface TMMNativeCircleLayer : CAShapeLayer

/// 绘制圆
/// - Parameters:
///   - centerX: 中心点 x，注意这里没有除以 density 直接来自于 compose
///   - centerY: 中心点 y，注意这里没有除以 density 直接来自于 compose
///   - radius: 圆的半径，注意这里没有除以 density 直接来自于 compose
///   - paintColor: 填充颜色
///   - paintStyle: 填充类型
///   - strokeWidth: 边框宽度
- (void)drawWithCenterX:(CGFloat)centerX
                centerY:(CGFloat)centerY
                 radius:(CGFloat)radius
             paintColor:(UIColor *)paintColor
             paintStyle:(TMMNativeDrawPaintingStyle)paintStyle
            strokeWidth:(CGFloat)strokeWidth;

@end

NS_ASSUME_NONNULL_END
