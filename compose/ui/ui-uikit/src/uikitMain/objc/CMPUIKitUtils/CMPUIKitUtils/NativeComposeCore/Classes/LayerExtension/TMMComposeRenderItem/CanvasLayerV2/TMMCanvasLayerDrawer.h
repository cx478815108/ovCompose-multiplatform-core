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
#import "TMMCALayerSaveState.h"

@class TMMComposeNativePaint;
@class TMMNativeBasicShader;
@class TMMComposeNativeColorFilter;
@class TMMGaussianBlurFilter;

typedef intptr_t(^TMMNativeOneResultBlock)(void);

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawClipLayer(
    float left, float top, float right, float bottom,
    float topLeftCornerRadiusX, float topLeftCornerRadiusY,
    float topRightCornerRadiusX, float topRightCornerRadiusY,
    float bottomLeftCornerRadiusX, float bottomLeftCornerRadiusY,
    float bottomRightCornerRadiusX, float bottomRightCornerRadiusY,
    float density, const CALayerSaveState *saveState, CALayer *clipLayer);

FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawClipLayerWithRect(
    float left, float top, float right, float bottom, float density,
    TMMNativeDrawClipOp clipOp, const CALayerSaveState *saveState, CALayer *clipLayer);

FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawClipLayerWithPath(
    UIBezierPath *path, TMMNativeDrawClipOp clipOp, float density, const CALayerSaveState *saveState, CALayer *clipLayer);

// 线条绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawLine(
    CGFloat pointX1, CGFloat pointY1,
    CGFloat pointX2, CGFloat pointY2, float density,
    TMMComposeNativePaint *paint, TMMNativeBasicShader *shader, const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 矩形绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawRect(
    float left, float top, float right, float bottom, float density, TMMComposeNativePaint *paint,
    TMMNativeBasicShader *shader, const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 圆角矩形
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawRoundRect(
    float left, float top, float right, float bottom,
    float radiusX, float radiusY, float density, TMMComposeNativePaint *paint,
    TMMNativeBasicShader *shader, const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 椭圆绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawOval(
    float left, float top, float right, float bottom, float density,
    TMMComposeNativePaint *paint,const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 圆形绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawCircle(
    float centerX, float centerY, float radius,float density,
    TMMNativeBasicShader *shader, TMMComposeNativePaint *paint,
    const CALayerSaveState *saveState, CALayer *hostingLayer, CALayer *layerForDrawing);

// 圆弧绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawArc(
    float left, float top, float right, float bottom, float density,
    float startAngle, float sweepAngle, bool useCenter,
    TMMComposeNativePaint *paint, const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 路径绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawPath(
    UIBezierPath *path, TMMNativeBasicShader *shader, TMMComposeNativePaint *paint, TMMNativeDrawPathOperation pathOperation,
    float density, const CALayerSaveState *saveState, CALayer *hostingLayer, CALayer *layerForDrawing);

// 图像绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawImage(
    intptr_t imagePointer, float topLeftOffsetX, float topLeftOffsetY,
    float density, TMMComposeNativePaint *paint,
    const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 文字位图绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawTextSkBitmap(
    intptr_t skBitmap, int32_t cacheKey, int width, int height,
    float density, const CALayerSaveState *saveState, CALayer *layerForDrawing);

FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawTextSkBitmapWithUIImagePtr(
    intptr_t imagePtr, int width, int height, float density, const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 图像矩形绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawImageRect(
    intptr_t imagePointer,
    float srcOffsetX, float srcOffsetY, int srcSizeWidth, int srcSizeHeight,
    float dstOffsetX, float dstOffsetY, int dstSizeWidth, int dstSizeHeight, float density,
    TMMComposeNativeColorFilter *colorFilter, TMMGaussianBlurFilter *blurFilter,
    TMMComposeNativePaint *paint, const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 绘制文本异步任务
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawTextAsyncTask(
    TMMNativeOneResultBlock globalTask, int32_t cacheKey, int width, int height,
    float density, const CALayerSaveState *saveState, CALayer *layerForDrawing);

// 原始点绘制
FOUNDATION_EXTERN TMM_ALWAYS_INLINE void TMMCALayerDrawRawPoints(
    NSArray<NSNumber*> *points, TMMComposeNativePaint *paint, float density, 
    const CALayerSaveState *saveState, CALayer *layerForDrawing);

NS_ASSUME_NONNULL_END


