//
//  TMMCanvasDrawerUitls.h
//  UIKitCanvas
//
//  Created by 陈雄 on 2025/3/7.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 绘制圆角矩形
UIBezierPath * _Nullable TMMCreatRoundedRectPathWithRoundRectParamsV2(
    const CGRect rect,
    const float topLeftCornerRadiusX,
    const float topLeftCornerRadiusY,
    const float topRightCornerRadiusX,
    const float topRightCornerRadiusY,
    const float bottomLeftCornerRadiusX,
    const float bottomLeftCornerRadiusY,
    const float bottomRightCornerRadiusX,
    const float bottomRightCornerRadiusY);

NS_ASSUME_NONNULL_END
