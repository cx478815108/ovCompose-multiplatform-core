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
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// 该类将会在 Kotlin 侧进行初始化，并携带 Kotlin 侧的 Paint 信息，最终传递给 Native 侧使用
@interface TMMComposeNativePaint : NSObject

@property (nonatomic, assign) float alpha;
@property (nonatomic, assign) uint64_t colorValue;
@property (nonatomic, assign) TMMNativeDrawBlendMode blendMode;
@property (nonatomic, assign) TMMNativeDrawPaintingStyle style;
@property (nonatomic, assign) float strokeWidth;
@property (nonatomic, assign) TMMNativeDrawStrokeCap strokeCap;
@property (nonatomic, assign) TMMNativeDrawStrokeJoin strokeJoin;
@property (nonatomic, assign) float strokeMiterLimit;
@property (nonatomic, assign) TMMNativeDrawFilterQuality filterQuality;
@property (nonatomic, assign) BOOL isAntiAlias;
@property (nonatomic, strong, nullable) id shader;
@property (nonatomic, strong, nullable) id pathEffect;
@property (nonatomic, strong, nullable) id colorFilter;

/// 从 colorValue 中获取一个 UIColor
- (UIColor *)colorFromColorValue;

/// 准备复用
- (void)prepareForReuse;

@end

NS_ASSUME_NONNULL_END
