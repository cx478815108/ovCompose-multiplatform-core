//
//  TMMNativeRoundRectLayer.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/16.
//

#import "TMMNativeRoundRectLayer.h"
#import "TMMComposeNativePath.h"
#import "TMMDrawUtils.h"
#import "TMMComposeNativePaint.h"
#import "CALayer+TMMLookInSupport.h"
#import "TMMComposeNativePaint.h"

@interface TMMNativeRoundRectLayer()
@property (nonatomic, strong) CAShapeLayer *maskLayer;
@property (nonatomic, copy) NSString *lookInDebugTitle;
@end

@implementation TMMNativeRoundRectLayer

- (void)updatePath:(TMMComposeNativePath *)path paint:(TMMComposeNativePaint *)paint {
    self.backgroundColor = [paint colorFromColorValue].CGColor;
    self.maskLayer.path = [path bezierPath].CGPath;
    if (path.pathOperation == TMMNativeDrawPathOperationDifference) {
        // 如果pathOperation为Diffrence，则设置fillRule，对重叠区域进行裁剪
        self.maskLayer.fillRule = kCAFillRuleEvenOdd;
    }
}

- (void)updateUIBezierPath:(UIBezierPath *)path
               strokeWidth:(CGFloat)strokeWidth
                     color:(UIColor *)color
                 strokeCap:(TMMNativeDrawStrokeCap)strokeCap {
    self.backgroundColor = color.CGColor;
    self.maskLayer.path = path.CGPath;
    if (strokeWidth > 0) {
        self.maskLayer.fillColor = [UIColor clearColor].CGColor;
        self.maskLayer.lineWidth = strokeWidth;
        self.maskLayer.strokeColor = color.CGColor;
        // 处理两端的样式
        switch (strokeCap) {
            case TMMNativeDrawStrokeCapRound:
                self.maskLayer.lineCap = kCALineCapRound;
                break;
            case TMMNativeDrawStrokeCapButt:
                self.maskLayer.lineCap = kCALineCapButt;
                break;
            case TMMNativeDrawStrokeCapSquare:
                self.maskLayer.lineCap = kCALineCapSquare;
            default:
                self.maskLayer.lineCap = kCALineCapButt;
                break;
        }
    }
}

#pragma mark -
- (CAShapeLayer *)maskLayer {
    if (_maskLayer) {
        return _maskLayer;
    }
    _maskLayer = [CAShapeLayer layer];
    self.mask = _maskLayer;
    return _maskLayer;
}

#pragma mark - debug
- (void)tmmcompose_setDebugTitle:(NSString *)debugTitle {
    self.lookInDebugTitle = debugTitle;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : [self.lookInDebugTitle length] > 0 ? self.lookInDebugTitle : @"RoundRect",
    };
}

@end
