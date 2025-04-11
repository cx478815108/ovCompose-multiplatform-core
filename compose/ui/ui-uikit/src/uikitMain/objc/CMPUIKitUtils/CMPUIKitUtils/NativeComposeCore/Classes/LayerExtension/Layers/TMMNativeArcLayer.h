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

#import <UIKit/UIKit.h>

/// 圆弧 Layer
@interface TMMNativeArcLayer : CALayer

/// 圆弧的宽度（决定椭圆横向半径）
@property (nonatomic, assign) CGFloat width;

/// 圆弧的高度（决定椭圆纵向半径）
@property (nonatomic, assign) CGFloat height;

/// 起始角度
@property (nonatomic, assign) CGFloat startAngle;

/// 扫过的角度
@property (nonatomic, assign) CGFloat sweepAngle;

/// 是否连接到中心点绘制扇形（YES=扇形，NO=圆弧）
@property (nonatomic, assign) BOOL useCenter;

/// 填充/描边颜色（useCenter=YES时填充，NO时描边）
@property (nonatomic, strong) UIColor *color;

/// 描边线宽（仅useCenter=NO时生效）
@property (nonatomic, assign) CGFloat strokeWidth;

/// 更新圆弧/扇形所有参数
/// - Parameters:
///   - width: 椭圆横向直径
///   - height: 椭圆纵向直径
///   - startAngle: 起始角度
///   - sweepAngle: 扫过角度
///   - useCenter: 是否连接中心点
///   - color: 填充/描边色
///   - strokeWidth: 描边宽度
- (void)updateArc:(CGFloat)width
           height:(CGFloat)height
       startAngle:(CGFloat)startAngle
       sweepAngle:(CGFloat)sweepAngle
        useCenter:(BOOL)useCenter
            color:(UIColor *)color
      strokeWidth:(CGFloat)strokeWidth;

@end
