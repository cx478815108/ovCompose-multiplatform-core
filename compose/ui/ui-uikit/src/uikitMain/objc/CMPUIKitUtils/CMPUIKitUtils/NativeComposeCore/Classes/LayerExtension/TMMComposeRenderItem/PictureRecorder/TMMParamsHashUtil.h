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

@class TMMComposeNativePaint;

/// 计算 drawCircle 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawCircle(TMMComposeNativePaint *paint,
                                                    float centerX,
                                                    float centerY,
                                                    float radius,
                                                    float translateX,
                                                    float translateY,
                                                    float width,
                                                    float height);

/// 计算 drawLine 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawLine(TMMComposeNativePaint *paint,
                                                  float pointX1,
                                                  float pointY1,
                                                  float pointX2,
                                                  float pointY2,
                                                  float originX,
                                                  float originY);

/// 计算 drawRect 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawRect(TMMComposeNativePaint *paint, 
                                                  float translateX,
                                                  float translateY,
                                                  float left, 
                                                  float top,
                                                  float right,
                                                  float bottom);

/// 计算 drawRoundRect 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawRoundRect(TMMComposeNativePaint *paint, 
                                                       float translateX,
                                                       float translateY,
                                                       float left,
                                                       float top,
                                                       float right,
                                                       float bottom,
                                                       float radiusX,
                                                       float radiusY);

NS_ASSUME_NONNULL_END
