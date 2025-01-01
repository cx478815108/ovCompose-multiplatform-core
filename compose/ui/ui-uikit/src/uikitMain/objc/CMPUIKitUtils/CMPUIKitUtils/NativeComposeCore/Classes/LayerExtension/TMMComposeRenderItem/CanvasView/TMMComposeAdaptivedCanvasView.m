//
//  TMMComposeRenderView.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/9.
//

#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "UIViewUtils.h"

@interface TMMComposeAdaptivedCanvasView()
@property (nonatomic, strong, nullable) NSMutableArray <UIView *> *frontViews;
@end

@implementation TMMComposeAdaptivedCanvasView

+ (Class)layerClass {
    return [TMMComposeAdaptivedCanvasLayer class];
}

- (void)prepareForReuse {
    self.hidden = NO;
    self.alpha = 1.0;
    _canBeRemovedDuringReusing = NO;
    [(TMMComposeAdaptivedCanvasLayer *)self.layer prepareForReuse];
}

- (void)enterReusePool {
    _canBeRemovedDuringReusing = YES;
    TMMCMPUIViewFastRemoveFromSuperview(self);
    for (UIView *view in self.subviews) {
        TMMCMPUIViewFastRemoveFromSuperview(view);
    }
    [(TMMComposeAdaptivedCanvasLayer *)self.layer enterReusePool];
}

/// 使用Matrix变换UIView矩阵，还原Compose中的Matrix操作
- (void)applyTransformMatrix:(float)rotationX
                   rotationY:(float)rotationY
                   rotationZ:(float)rotationZ
                      scaleX:(float)scaleX
                      scaleY:(float)scaleY
                translationX:(float)translationX
                translationY:(float)translationY
                transformM34:(double)transformM34 {
    CATransform3D transform = CATransform3DIdentity;
    // 处理translation
    transform = CATransform3DTranslate(transform, translationX, translationY, 0);
    // 进行rotation的变换
    transform = CATransform3DRotate(transform, rotationZ * M_PI / 180, 0, 0, 1);
    transform = CATransform3DRotate(transform, rotationY * M_PI / 180, 0, 1, 0);
    transform = CATransform3DRotate(transform, rotationX * M_PI / 180, 1, 0, 0);
    
    // 处理m34矩阵乘积
    if (transformM34 != 0) {
        CATransform3D concatMatrix = CATransform3DIdentity;
        concatMatrix.m34 = transformM34;
        transform = CATransform3DConcat(transform, concatMatrix);
    }
    //进行scale的变换
    transform = CATransform3DScale(transform, scaleX, scaleY, 1);
    // 修改矩阵内部的值
    transform.m31 = 0;
    transform.m32 = 0;
    transform.m34 = 0;
    transform.m13 = 0;
    transform.m23 = 0;
    transform.m43 = 0;
    // 设置矩阵
    self.layer.transform = transform;
}

- (void)addViewToFront:(UIView *)view {
    [self.frontViews addObject:view];
}

- (void)layerDidFinishDraw {
    for (UIView *view in _frontViews) {
        if (view.superview == self) {
            [self bringSubviewToFront:view];
        } else {
            [view removeFromSuperview];
            [self addSubview:view];
        }
    }
    [_frontViews removeAllObjects];
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *view = [super hitTest:point withEvent:event];
    return view == self ? nil : view;
}

- (NSMutableArray<UIView *> *)frontViews {
    if (_frontViews) {
        return _frontViews;
    }
    _frontViews = @[].mutableCopy;
    return _frontViews;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"View",
        @"properties" : @[
            @{
                @"title" : @"View 信息",
                @"valueType" : @"string",
                @"section" : @"View 详细信息",
                @"value" : [NSString stringWithFormat:@"%@", self]
            }
        ]
    };
}

@end
