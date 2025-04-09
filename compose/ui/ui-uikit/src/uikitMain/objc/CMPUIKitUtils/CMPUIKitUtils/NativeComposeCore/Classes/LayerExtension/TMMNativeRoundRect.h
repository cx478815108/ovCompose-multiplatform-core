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


#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// 该类主要是包装了一些圆角参数，将会被直接应用到 Kotlin 侧
@interface TMMNativeRoundRect : NSObject

/// The offset of the left edge of this rectangle from the x axis
@property (nonatomic, assign) float left;

/// The offset of the top edge of this rectangle from the y axis
@property (nonatomic, assign) float top;

/// The offset of the right edge of this rectangle from the x axis
@property (nonatomic, assign) float right;

/// The offset of the bottom edge of this rectangle from the y axis
@property (nonatomic, assign) float bottom;

@property (nonatomic, assign) float topLeftCornerRadiusX;
@property (nonatomic, assign) float topLeftCornerRadiusY;

@property (nonatomic, assign) float topRightCornerRadiusX;
@property (nonatomic, assign) float topRightCornerRadiusY;

@property (nonatomic, assign) float bottomRightCornerRadiusX;
@property (nonatomic, assign) float bottomRightCornerRadiusY;

@property (nonatomic, assign) float bottomLeftCornerRadiusX;
@property (nonatomic, assign) float bottomLeftCornerRadiusY;

- (BOOL)containsWithPointX:(float)pointX pointY:(float)pointY;

/// 获取一个对所有字段取 hash 的值，如果一个对象上的字段的值一直，则获取的 datahash 一致
- (NSUInteger)dataHash;

@end

NS_ASSUME_NONNULL_END
