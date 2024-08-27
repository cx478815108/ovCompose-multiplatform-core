//
//  TMMNativeComposeGradientLayer.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import "TMMNativeComposeGradientLayer.h"
#import "TMMNativeLinearGradientShader.h"
#import "TMMNativeRadialGradientShader.h"
#import "TMMNativeSweepGradientShader.h"
#import "CALayer+TMMLookInSupport.h"
#import "TMMDrawUtils.h"
#import "TMMSharedLayerDelegate.h"

@interface TMMNativeComposeGradientLayer()
@property (nonatomic, strong) TMMNativeBasicShader *shader;
@property (nonatomic, copy) NSString *lookInDebugTitle;
@end

@implementation TMMNativeComposeGradientLayer

- (instancetype)init {
    self = [super init];
    if (self) {
        // 必须这么搞... 才能完全断绝所有的隐式动画，暂时不知道什么原因
        [super setDelegate:TMMNoAnimationSharedLayerDelegate()];
    }
    return self;
}

- (void)setDelegate:(id<CALayerDelegate>)delegate {}

- (id<CALayerDelegate>)delegate {
    return TMMNoAnimationSharedLayerDelegate();
}

- (void)applyShader:(TMMNativeBasicShader *)shader {
    if (self.shader != shader) {
        self.shader = shader;
        if ([shader isKindOfClass:[TMMNativeLinearGradientShader class]]) {
            [self applyLinearGradientShader:(TMMNativeLinearGradientShader *)shader];
        } else if ([shader isKindOfClass:[TMMNativeRadialGradientShader class]]) {
            [self applyRadialGradientShader:(TMMNativeRadialGradientShader *)shader];
        } else if ([shader isKindOfClass:[TMMNativeSweepGradientShader class]]) {
            [self applySweepGradientShader:(TMMNativeSweepGradientShader *)shader];
        }
    }
    
    if (!shader){
        self.colors = nil;
        self.locations = nil;
    }
}

#pragma mark - private
- (void)applyLinearGradientShader:(TMMNativeLinearGradientShader *)shader {
    const CGFloat denstity = TMMComposeCoreDeviceDensity();
    const CGSize layerSize = self.frame.size;
    const CGPoint from = shader.from;
    const CGPoint to = shader.to;
    self.type = kCAGradientLayerAxial;
    self.colors = shader.colors;
    self.locations = shader.colorStops;
    if (from.y <=0 && to.y <= 0) {
        const float fromX = from.x / denstity;
        const float toX = to.x / denstity;
        // horizontalGradient
        self.startPoint = (CGPoint){
            .x = MIN(fromX / layerSize.width, 1),
            .y = 0.5,
        };
        self.endPoint = (CGPoint){
            .x = MIN(toX / layerSize.width, 1),
            .y = 0.5,
        };
    } else if (from.x <= 0 && to.x <= 0) {
        const float fromY = from.y / denstity;
        const float toY = to.y / denstity;
        // verticalGradient
        self.startPoint = (CGPoint){
            .x = 0.5,
            .y = MIN(fromY / layerSize.height, 1),
        };
        self.endPoint = (CGPoint){
            .x = 0.5,
            .y = MIN(toY / layerSize.height, 1),
        };
    } else {
        // linearGradient
        const float fromX = from.x / denstity;
        const float fromY = from.y / denstity;
        const float toX = to.x / denstity;
        const float toY = to.y / denstity;
        self.startPoint = (CGPoint){
            .x = MIN(fromX / layerSize.width, 1),
            .y = MIN(fromY / layerSize.height, 1)
        };
        self.endPoint = (CGPoint){
            .x = MIN(toX / layerSize.width, 1),
            .y = MIN(toY / layerSize.height, 1)
        };
    }
}

- (void)applyRadialGradientShader:(TMMNativeRadialGradientShader *)shader {
    const CGFloat denstity = TMMComposeCoreDeviceDensity();
    const CGSize layerSize = self.frame.size;
    CGFloat startPointX = (shader.center.x / denstity) / layerSize.width;
    CGFloat startPointY = (shader.center.y / denstity) / layerSize.height;
    const float radius = (shader.radius / denstity);
    self.type = kCAGradientLayerRadial;
    self.colors = shader.colors;
    self.locations = shader.colorStops;
    self.startPoint = CGPointMake(startPointX, startPointY);
    self.endPoint = (CGPoint){
        .x = (startPointX + radius / layerSize.width),
        .y = (startPointY + radius / layerSize.height),
    };
}

- (void)applySweepGradientShader:(TMMNativeSweepGradientShader *)shader {
    if (@available(iOS 12.0, *)) {
        const CGFloat denstity = TMMComposeCoreDeviceDensity();
        const float startX = shader.center.x / denstity;
        const float startY = shader.center.y / denstity;
        const CGSize layerSize = self.frame.size;
        self.type = kCAGradientLayerConic;
        self.colors = shader.colors;
        self.locations = shader.colorStops;
        self.startPoint = (CGPoint){
            .x = MIN((startX / layerSize.width), 1),
            .y = MIN((startY / layerSize.height), 1),
        };
        self.endPoint = CGPointMake(1, self.startPoint.y);
    }
}

#pragma mark - debug
- (void)tmmcompose_setDebugTitle:(NSString *)debugTitle {
    self.lookInDebugTitle = debugTitle;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : [self.lookInDebugTitle length] > 0 ? self.lookInDebugTitle : @"Layer",
    };
}

@end
