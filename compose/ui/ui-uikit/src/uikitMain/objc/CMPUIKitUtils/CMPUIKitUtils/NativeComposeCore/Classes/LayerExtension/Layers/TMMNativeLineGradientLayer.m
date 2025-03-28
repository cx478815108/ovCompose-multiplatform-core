//
//  TMMNativeLineGradientLayer.m
//  CMPUIKitUtils
//
//  Created by 闫文静 on 2025/3/17.
//

#import "TMMNativeLineGradientLayer.h"

#import "TMMComposeNativePath.h"
#import "TMMDrawUtils.h"
#import "CALayer+TMMLookInSupport.h"

@interface TMMNativeLineGradientLayer()
@property (nonatomic, assign, readonly) CGFloat density;
@end

@implementation TMMNativeLineGradientLayer

- (instancetype)init {
    self = [super init];
    if (self) {
        _density = TMMComposeCoreDeviceDensity();
    }
    return self;
}

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)drawWithPointX1:(CGFloat)pointX1
                pointY1:(CGFloat)pointY1
                pointX2:(CGFloat)pointX2
                pointY2:(CGFloat)pointY2
              lineWidth:(CGFloat)lineWidth
                 shader:(TMMNativeLinearGradientShader *)shader
              strokeCap:(TMMNativeDrawStrokeCap)strokeCap {
    const CGFloat scaledWidth = lineWidth / _density;
    const CGFloat strokeRadius = scaledWidth / 2;

    // 计算起始和结束点
    const CGFloat startPointX = (pointX1 - MIN(pointX1, pointX2)) / _density;
    const CGFloat startPointY = (pointY1 - MIN(pointY1, pointY2)) / _density;
    const CGFloat endPointX = (pointX2 - MIN(pointX1, pointX2)) / _density;
    const CGFloat endPointY = (pointY2 - MIN(pointY1, pointY2)) / _density;

    // 创建线条路径
    UIBezierPath *path = [UIBezierPath bezierPath];
    [path moveToPoint:CGPointMake(startPointX, startPointY)];
    [path addLineToPoint:CGPointMake(endPointX, endPointY)];

    // 创建形状层
    CAShapeLayer *shapeLayer = self.mask;
    if (!shapeLayer) {
        shapeLayer = [CAShapeLayer layer];
        // 将形状层设置为渐变层的遮罩
        self.mask = shapeLayer;
    }
    shapeLayer.path = [path CGPath];
    shapeLayer.lineWidth = scaledWidth;
    shapeLayer.fillColor = [UIColor clearColor].CGColor; // 确保填充颜色为透明
    shapeLayer.strokeColor = [UIColor blackColor].CGColor;

    // 设置线条的端点样式
    switch (strokeCap) {
        case TMMNativeDrawStrokeCapRound:
            shapeLayer.lineCap = kCALineCapRound;
            break;
        case TMMNativeDrawStrokeCapButt:
            shapeLayer.lineCap = kCALineCapButt;
            break;
        case TMMNativeDrawStrokeCapSquare:
            shapeLayer.lineCap = kCALineCapSquare;
            break;
        default:
            shapeLayer.lineCap = kCALineCapButt;
            break;
    }

    // 设置渐变层
    self.colors = shader.colors;
    self.locations = shader.colorStops;

    CGPoint startPoint = CGPointMake(pointX1, pointY1);
    CGPoint endPoint = CGPointMake(pointX2, pointY2);
    
    // 设置渐变层的框架
    CGRect boundingBox = CGRectMake(MIN(startPointX, endPointX),
                                    MIN(startPointY, endPointY),
                                    fabs(endPointX - startPointX),
                                    fabs(endPointY - startPointY));
    if (startPoint.y <=0 && endPoint.y <= 0) {
        const float fromX = startPoint.x / _density;
        const float toX = endPoint.x / _density;
        // horizontalGradient
        self.startPoint = (CGPoint){
            .x = MIN(fromX / boundingBox.size.width, 1),
            .y = 0,
        };
        self.endPoint = (CGPoint){
            .x = MIN(toX / boundingBox.size.width, 1),
            .y = 0,
        };
    } else if (startPoint.x <= 0 && endPoint.x <= 0) {
        const float fromY = startPoint.y / _density;
        const float toY = endPoint.y / _density;
        // verticalGradient
        self.startPoint = (CGPoint){
            .x = 0,
            .y = MIN(fromY / boundingBox.size.height, 1),
        };
        self.endPoint = (CGPoint){
            .x = 0,
            .y = MIN(toY / boundingBox.size.height, 1),
        };
    } else {
        // linearGradient
        const float fromX = startPoint.x / _density;
        const float fromY = startPoint.y / _density;
        const float toX = endPoint.x / _density;
        const float toY = endPoint.y / _density;
        self.startPoint = (CGPoint){
            .x = MIN(fromX / boundingBox.size.width, 1),
            .y = MIN(fromY / boundingBox.size.height, 1)
        };
        self.endPoint = (CGPoint){
            .x = MIN(toX / boundingBox.size.width, 1),
            .y = MIN(toY / boundingBox.size.height, 1)
        };
    }

    shapeLayer.frame = boundingBox;
}

#pragma mark - lookin debug
- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"Line",
    };
}

@end
