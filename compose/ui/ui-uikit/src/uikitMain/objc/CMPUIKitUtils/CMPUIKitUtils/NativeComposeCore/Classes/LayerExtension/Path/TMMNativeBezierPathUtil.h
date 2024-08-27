//
//  TMMNativeBezierPathUtil.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class TMMNativeRoundRect;

FOUNDATION_EXTERN UIBezierPath *TMMCreatRoundedRectPathWithComposeRoundRect(TMMNativeRoundRect *roundRect);
FOUNDATION_EXTERN UIBezierPath *TMMCreatRoundedRectPathWithRoundRectParams(float left,
                                                                           float top,
                                                                           float right,
                                                                           float bottom,
                                                                           float topLeftCornerRadiusX,
                                                                           float topLeftCornerRadiusY,
                                                                           float topRightCornerRadiusX,
                                                                           float topRightCornerRadiusY,
                                                                           float bottomLeftCornerRadiusX,
                                                                           float bottomLeftCornerRadiusY,
                                                                           float bottomRightCornerRadiusX,
                                                                           float bottomRightCornerRadiusY);


NS_ASSUME_NONNULL_END
