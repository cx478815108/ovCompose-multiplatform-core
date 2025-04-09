/*
 * Tencent is pleased to support the open source community by making tvCompose available.
 * Copyright (C) 2025 THL A29 Limited, a Tencent company. All rights reserved.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "UIViewUtils.h"

@interface TMMComposeAdaptivedCanvasView()

@end

@implementation TMMComposeAdaptivedCanvasView

+ (Class)layerClass {
    return [TMMComposeAdaptivedCanvasLayer class];
}

- (void)prepareForReuse {
    self.clipsToBounds = YES;
    self.hidden = NO;
    self.alpha = 1.0;
    TMMCMPUIViewFastRemoveFromSuperview(self);
    NSArray<TMMComposeAdaptivedCanvasView *> *subviews = self.subviews;
    for (NSInteger i = subviews.count - 1; i >=0; i--) {
        TMMCMPUIViewFastRemoveFromSuperview(subviews[i]);
    }
    [(TMMComposeAdaptivedCanvasLayer *)self.layer prepareForReuse];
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

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *view = [super hitTest:point withEvent:event];
    return view == self ? nil : view;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"View",
        @"properties" : @[
            @{
                @"title" : @"View 信息",
                @"valueType" : @"string",
                @"section" : @"ClipView 详细信息",
                @"value" : [NSString stringWithFormat:@"%@", self]
            },
            @{
                @"title" : @"window 信息",
                @"valueType" : @"string",
                @"section" : @"View window信息",
                @"value" : [NSString stringWithFormat:@"%@", self.window]
            }
        ]
    };
}

@end
