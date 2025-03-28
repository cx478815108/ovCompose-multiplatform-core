//
//  TMMCanvasDrawerUitls.m
//  UIKitCanvas
//
//  Created by 陈雄 on 2025/3/7.
//

#import "TMMCanvasDrawerUitls.h"

UIBezierPath * _Nullable TMMCreatRoundedRectPathWithRoundRectParamsV2(
    const CGRect rect,
    const float topLeftCornerRadiusX,
    const float topLeftCornerRadiusY,
    const float topRightCornerRadiusX,
    const float topRightCornerRadiusY,
    const float bottomLeftCornerRadiusX,
    const float bottomLeftCornerRadiusY,
    const float bottomRightCornerRadiusX,
    const float bottomRightCornerRadiusY) {
    
    const float width = rect.size.width;
    const float height = rect.size.height;
    const float originX = rect.origin.x;
    const float originY = rect.origin.y;
    
    const float topLeftRadius = topLeftCornerRadiusX;
    const float topRightRadius = topRightCornerRadiusX;
    const float bottomLeftRadius = bottomLeftCornerRadiusX;
    const float bottomRightRadius = bottomRightCornerRadiusX;
    
    if (width <= 0 || height <=0 ) {
        return nil;
    }
    
    UIBezierPath *path = [UIBezierPath bezierPath];
    // Start at the top-left corner
    [path moveToPoint:CGPointMake(originX + topLeftRadius, originY)];
    
    // Top edge and top-right corner
    [path addLineToPoint:CGPointMake(originX + width - topRightRadius, originY)];
    [path addArcWithCenter:CGPointMake(originX + width - topRightRadius, originY + topRightRadius)
                    radius:topRightRadius
                startAngle:3 * M_PI / 2
                  endAngle:0
                 clockwise:YES];
    
    // Right edge and bottom-right corner
    [path addLineToPoint:CGPointMake(originX + width, originY + height - bottomRightRadius)];
    [path addArcWithCenter:CGPointMake(originX + width - bottomRightRadius, originY + height - bottomRightRadius)
                    radius:bottomRightRadius
                startAngle:0
                  endAngle:M_PI / 2
                 clockwise:YES];
    
    // Bottom edge and bottom-left corner
    [path addLineToPoint:CGPointMake(originX + bottomLeftRadius, originY + height)];
    [path addArcWithCenter:CGPointMake(originX + bottomLeftRadius, originY + height - bottomLeftRadius)
                    radius:bottomLeftRadius
                startAngle:M_PI / 2
                  endAngle:M_PI
                 clockwise:YES];
    
    // Left edge and top-left corner
    [path addLineToPoint:CGPointMake(originX, originY + topLeftRadius)];
    [path addArcWithCenter:CGPointMake(originX + topLeftRadius, originY + topLeftRadius)
                    radius:topLeftRadius
                startAngle:M_PI
                  endAngle:3 * M_PI / 2
                 clockwise:YES];
    
    // Close the path
    [path closePath];
    return path;
}
