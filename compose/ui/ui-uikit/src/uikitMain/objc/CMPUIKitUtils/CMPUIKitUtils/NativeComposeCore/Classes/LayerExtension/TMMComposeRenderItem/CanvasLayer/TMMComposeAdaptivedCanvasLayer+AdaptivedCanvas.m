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


#import "TMMComposeAdaptivedCanvasLayer+AdaptivedCanvas.h"
#import "TMMNativeComposeMatrix.h"
#import "TMMDrawUtils.h"
#import "TMMComposeNativePaint.h"
#import "TMMComposeNativePath.h"
#import "TMMNativePictureRecorder.h"
#import "TMMNativeBezierPathUtil.h"
#import "TMMNativeBasicShader.h"
#import "TMMNativeComposeGradientLayer.h"
#import "TMMNativeRoundRectLayer.h"
#import "TMMComposeMemoryCache.h"
#import "TMMNativeDrawLayer.h"
#import "TMMGaussianBlurFilter.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMNativeLineLayer.h"
#import "TMMNativeCircleLayer.h"
#import "TMMParamsHashUtil.h"
#import "TMMComposeNativeColorFilter.h"
#import "TMMNativeArcLayer.h"
#import "TMMNativeColorFilterLayer.h"
#import "TMMImageBitmapUtil.h"
#import "TMMAsyncTaskLayer.h"

#define FLOAT_EQUAL(a, b) (ABS(a - b) < 0.00001)

@implementation TMMComposeAdaptivedCanvasLayer (AdaptivedCanvas)

#pragma mark - TMMNativeComposeAdaptivedCanvas
- (void)translate:(float)dx dy:(float)dy {
    self.translateX += dx;
    self.translateY += dy;
}

- (void)scale:(float)sx sy:(float)sy {
    self.transform = CATransform3DScale(self.transform, sx, sy, 1);
}

- (void)rotate:(float)degrees {
    // 注意这里是旋转Z轴
    self.transform = CATransform3DRotate(self.transform, degrees * (M_PI / 180), 0, 0, 1);
}

- (void)skew:(float)sx sy:(float)sy {
    
}

- (void)concat:(TMMNativeComposeMatrix *)matrix {
    self.transform = CATransform3DConcat(self.transform, [matrix transform3D]);
}

- (void)clearClip {
    self.cornerRadius = 0;
    self.mask = nil;
}

/// 这个方法单独对应 skia.clipRRect，Kotlin 侧会单独通过 updateLayerProperties 记录下需要 clip 的形状，
/// 等到 draw 的时候，直接将 pictureRecoder 的 canvas 给 clip 掉
/// 也就是说，我们应该直接对当前的 Layer 进行 clip
- (void)clipRoundRect:(float)left
                  top:(float)top
                right:(float)right
               bottom:(float)bottom
 topLeftCornerRadiusX:(float)topLeftCornerRadiusX
 topLeftCornerRadiusY:(float)topLeftCornerRadiusY
topRightCornerRadiusX:(float)topRightCornerRadiusX
topRightCornerRadiusY:(float)topRightCornerRadiusY
bottomLeftCornerRadiusX:(float)bottomLeftCornerRadiusX
bottomLeftCornerRadiusY:(float)bottomLeftCornerRadiusY
bottomRightCornerRadiusX:(float)bottomRightCornerRadiusX
bottomRightCornerRadiusY:(float)bottomRightCornerRadiusY {
    // case1: 4 个圆角一致，直接利用 CALayer 的能力，不需要使用 mask
    if (FLOAT_EQUAL(topLeftCornerRadiusX, topRightCornerRadiusX) &&
        FLOAT_EQUAL(topRightCornerRadiusX, bottomLeftCornerRadiusX) &&
        FLOAT_EQUAL(bottomLeftCornerRadiusX, bottomRightCornerRadiusY)) {
        const float density = TMMComposeCoreDeviceDensity();
        const float radius = topLeftCornerRadiusX / density;
        CGFloat currentRadius = self.cornerRadius;
        if (!FLOAT_EQUAL(currentRadius, radius)) {
            self.cornerRadius = radius;
        }
        self.masksToBounds = YES;
        // 这一行非常重要 Kt 侧 restore 后可以直接从 clipRect 变为 clipRoundRect，不同类型的 clip 为互斥类型
        self.mask = nil;
    } else {
        // case2: 4个圆角不一致
        self.cornerRadius = 0;
        CAShapeLayer *shapeLayer = self.mask;
        if (![shapeLayer isKindOfClass:[CAShapeLayer class]]) {
            shapeLayer = [CAShapeLayer layer];
        }
        UIBezierPath *path = TMMCreatRoundedRectPathWithRoundRectParams(left,
                                                                        top,
                                                                        right,
                                                                        bottom,
                                                                        topLeftCornerRadiusX,
                                                                        topLeftCornerRadiusY,
                                                                        topRightCornerRadiusX,
                                                                        topRightCornerRadiusY,
                                                                        bottomLeftCornerRadiusX,
                                                                        bottomLeftCornerRadiusY,
                                                                        bottomRightCornerRadiusX,
                                                                        bottomRightCornerRadiusY);
        shapeLayer.path = [path CGPath];
        self.mask = shapeLayer;
    }
}

- (void)clipRect:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
          clipOp:(TMMNativeDrawClipOp)clipOp {
    self.cornerRadius = 0;
    CAShapeLayer *shapeLayer = self.mask;
    if (![shapeLayer isKindOfClass:[CAShapeLayer class]]) {
        shapeLayer = [CAShapeLayer layer];
    }
    const CGFloat density = TMMComposeCoreDeviceDensity();
    CGRect rect = CGRectMake(left / density, top / density, (right - left) / density, (bottom - top) / density);
    UIBezierPath *path = [UIBezierPath bezierPathWithRect:rect];
    path.usesEvenOddFillRule = YES;
    shapeLayer.path = [path CGPath];
    if (clipOp == TMMNativeDrawClipOpDifference) {
        shapeLayer.fillRule = kCAFillRuleNonZero;
    } else {
        shapeLayer.fillRule = kCAFillRuleEvenOdd;
    }
    self.mask = shapeLayer;
}

- (void)clipPath:(TMMComposeNativePath *)path
          clipOp:(TMMNativeDrawClipOp)clipOp {
    self.cornerRadius = 0;
    CAShapeLayer *shapeLayer = self.mask;
    if (![shapeLayer isKindOfClass:[CAShapeLayer class]]) {
        shapeLayer = [CAShapeLayer layer];
    }

    shapeLayer.path = [path.bezierPath CGPath];
    self.mask = shapeLayer;
}

- (void)drawLine:(float)pointX1
         pointY1:(float)pointY1
         pointX2:(float)pointX2
         pointY2:(float)pointY2
         paint:(TMMComposeNativePaint *)paint {
    const CGFloat originX = self.translateX;
    const CGFloat originY = self.translateY;
    const uint64_t finalHash = TMMHashDrawLine(paint, pointX1, pointX2, pointY1, pointY2, originX, originY);
    const CGFloat strokeWidth = [paint strokeWidth];
    const TMMNativeDrawStrokeCap strokeCap = [paint strokeCap];
    UIColor *lineColor = [paint colorFromColorValue];
    TMMPictureRecorderAddCommand(self.pictureRecorder, TMMNativeDrawingTypeLine, finalHash, ^(TMMComposeAdaptivedCanvasLayer *_Nonnull hostingLayer,
                                                                                              TMMNativeLineLayer *_Nonnull layerForDrawing) {

        const CGFloat density = TMMComposeCoreDeviceDensity();
        const CGRect layerFrame = CGRectMake((originX + pointX1) / density,
                                             (originY + pointY1) / density,
                                             (pointX2 - pointX1) / density,
                                             (pointY2 - pointY1) / density);
        
        [layerForDrawing drawWithPointX1:pointX1
                                 pointY1:pointY1
                                 pointX2:pointX2
                                 pointY2:pointY2
                               lineWidth:strokeWidth
                               lineColor:lineColor
                               strokeCap:strokeCap];
        layerForDrawing.frame = layerFrame;
    });
}


- (void)drawLayer:(CALayer *)layer {
    TMMPictureRecorderAddDrawLayerCommand(self.pictureRecorder, layer, nil);
}

- (void)drawRect:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
           paint:(TMMComposeNativePaint *)paint {
    TMMNativeBasicShader *shader = [paint shader];
    TMMNativeDrawingType drawingType = shader
                                        ? TMMNativeDrawingTypeShaderRect
                                        : TMMNativeDrawingTypeRect;
    const CGFloat translateX = self.translateX;
    const CGFloat translateY = self.translateY;
    // 由于Paint对象会被复用，所以需要在添加到绘制队列前把颜色取出来
    UIColor *color = [paint colorFromColorValue];
    const TMMNativeDrawPaintingStyle paintStyle = paint.style;
    const CGFloat strokeWidth = paint.strokeWidth;
    const uint64_t finalHash = TMMHashDrawRect(paint, translateX, translateY, left, top, right, bottom);
    TMMPictureRecorderAddCommand(self.pictureRecorder, drawingType, finalHash, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                                                                CALayer * _Nonnull layerForDrawing) {
        const CGFloat denstity = TMMComposeCoreDeviceDensity();
        const CGRect layerFrame = CGRectMake((translateX + left - strokeWidth / 2) / denstity,
                                             (translateY + top - strokeWidth / 2)/ denstity,
                                             (right - left + strokeWidth) / denstity,
                                             (bottom - top + strokeWidth)  / denstity);
        
        layerForDrawing.frame = layerFrame;
        if (!shader) {
            // 如果是 Stroke 类型
            if (paintStyle == TMMNativeDrawPaintingStyleStroke) {
                layerForDrawing.borderWidth = strokeWidth / denstity;
                layerForDrawing.borderColor = color.CGColor;
                layerForDrawing.backgroundColor = [UIColor clearColor].CGColor;
            } else {
                // 如果是 FILL 类型，则填充 Layer
                layerForDrawing.borderWidth = 0;
                layerForDrawing.backgroundColor = color.CGColor;
            }
        } else {
            [(TMMNativeComposeGradientLayer *)layerForDrawing applyShader:shader];
        }
    });
}

- (void)drawRoundRect:(float)left
                  top:(float)top
                right:(float)right
               bottom:(float)bottom
              radiusX:(float)radiusX
              radiusY:(float)radiusY
                paint:(TMMComposeNativePaint *)paint {
    /**
     Compose 内部绘制 4 个大小一致圆角的圆角的时候，采用的 x，因此这里也用 x  去计算的圆角
     val radius = rrect.bottomLeftCornerRadius.x
     drawRoundRect(... cornerRadius = CornerRadius(radius), ...)
     */
    TMMNativeBasicShader *shader = [paint shader];
    TMMNativeDrawingType drawingType = shader
                                        ? TMMNativeDrawingTypeShaderRect
                                        : TMMNativeDrawingTypeRect;
    const CGFloat translateX = self.translateX;
    const CGFloat translateY = self.translateY;
    const TMMNativeDrawPaintingStyle paintStyle = paint.style;
    UIColor *paintColor = [paint colorFromColorValue];
    const CGFloat strokeWidth =  paint.strokeWidth;
    const uint64_t finalHash = TMMHashDrawRoundRect(paint, translateX, translateY, left, top, right, bottom, radiusX, radiusY);
    TMMPictureRecorderAddCommand(self.pictureRecorder, drawingType, finalHash, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                                                                CALayer * _Nonnull layerForDrawing) {
        const CGFloat denstity = TMMComposeCoreDeviceDensity();
        const CGRect layerFrame = CGRectMake((translateX + left - strokeWidth / 2) / denstity,
                                             (translateY + top - strokeWidth / 2) / denstity,
                                             (right - left + strokeWidth) / denstity,
                                             (bottom - top + strokeWidth) / denstity);
        
        layerForDrawing.frame = layerFrame;
        // 对比宽高，找到允许的最大半径  圆角计算最大半径应该加上strokeWidth
        float maxRadius = MIN(((bottom - top + strokeWidth) / 2 / denstity),(right - left + strokeWidth) / 2 / denstity);
        // 对比Radius和maxRadius，找到最小的Radius，避免Radius比宽高一半还大，导致样式与Skia不同的问题
        // radiusX在 Compose 侧已经收缩了边框的一半，CALayer在切圆角时是需要加上边框的，所以使用的应该是 radiusX + strokeWidth / 2
        // 注：会收缩一半的前提是 原 corner.x >= strokeWidth / 2,否则是Fill绘制

        float radius = MIN(((radiusX + strokeWidth / 2) / denstity), maxRadius);
        layerForDrawing.cornerRadius = radius;

        if (!shader) {
            // 如果是 Stroke 类型
            if (paintStyle == TMMNativeDrawPaintingStyleStroke) {
                const float borderWidth = strokeWidth / denstity;
                layerForDrawing.borderWidth = borderWidth;
                layerForDrawing.borderColor = paintColor.CGColor;
                // layer 可能有复用，这里需要清除一下 color，否则会导致仅仅绘制 border 的时候，带了背景色
                layerForDrawing.backgroundColor = [UIColor clearColor].CGColor;
            } else {
                // 如果是 FILL 类型，则填充Layer
                layerForDrawing.borderWidth = 0;
                layerForDrawing.backgroundColor = paintColor.CGColor;
            }
        } else {
            [(TMMNativeComposeGradientLayer *)layerForDrawing applyShader:shader];

            if (paintStyle == TMMNativeDrawPaintingStyleStroke) {

                UIBezierPath *fullPath = [UIBezierPath bezierPathWithOvalInRect:layerForDrawing.bounds];

                CGRect innerRect = CGRectMake(
                        (left + strokeWidth / 2) / denstity,
                        (top + strokeWidth / 2) / denstity,
                        (right - left - strokeWidth) / denstity,
                        (bottom - top - strokeWidth) / denstity
                );
                UIBezierPath * innerCirclePath = [UIBezierPath bezierPathWithRoundedRect:innerRect cornerRadius:radius];

                [fullPath appendPath:innerCirclePath];
                fullPath.usesEvenOddFillRule = YES;

                CAShapeLayer *maskLayer = layerForDrawing.mask;
                if (![maskLayer isKindOfClass:[CAShapeLayer class]]) {
                    maskLayer = [CAShapeLayer layer];
                }
                maskLayer.path = fullPath.CGPath;
                maskLayer.fillColor = [UIColor blackColor].CGColor;
                maskLayer.fillRule = kCAFillRuleEvenOdd;

                layerForDrawing.mask = maskLayer;
            }
        }
    });
}

- (void)drawOval:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
           paint:(TMMComposeNativePaint *)paint {
}

- (void)drawCircle:(float)centerX
           centerY:(float)centerY
            radius:(float)radius
             paint:(TMMComposeNativePaint *)paint {
    TMMNativeBasicShader *shader = [paint shader];
    TMMNativeDrawingType drawingType = shader
                                       ? TMMNativeDrawingTypeShaderCircle
                                       : TMMNativeDrawingTypeCircle;

    const CGFloat originX = self.translateX;
    const CGFloat originY = self.translateY;
    const CGFloat originWidth = CGRectGetWidth(self.frame);
    const CGFloat originHeight = CGRectGetHeight(self.frame);
    const uint64_t finalHash = TMMHashDrawCircle(
            paint, centerX, centerY, radius, originX, originY, originWidth, originHeight
    );

    const TMMNativeDrawPaintingStyle paintStyle = [paint style];
    const CGFloat strokeWidth = [paint strokeWidth];
    UIColor *paintColor = [paint colorFromColorValue];
    TMMPictureRecorderAddCommand(self.pictureRecorder, drawingType, finalHash, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                                                                                TMMNativeCircleLayer * _Nonnull layerForDrawing) {

        const CGFloat density = TMMComposeCoreDeviceDensity();
        const CGFloat x = originX / density;
        const CGFloat y = originY / density;
        const CGRect layerFrame = CGRectMake(x,
                                             y,
                                             originWidth - x,
                                             originHeight - y);

        layerForDrawing.frame = layerFrame;
        if (!shader) {
            [layerForDrawing drawWithCenterX:centerX
                                     centerY:centerY
                                      radius:radius
                                  paintColor:paintColor
                                  paintStyle:paintStyle
                                 strokeWidth:strokeWidth];
        } else {
            [(TMMNativeComposeGradientLayer *)layerForDrawing applyShader:shader];
            // 初始化圆形遮罩
            CAShapeLayer *circleMask = layerForDrawing.mask;
            if (![circleMask isKindOfClass:[CAShapeLayer class]]) {
                circleMask = [CAShapeLayer layer];
            }

            // 创建一个圆形路径
            UIBezierPath * circlePath = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(
                    0,
                    0,
                    radius * 2 / density,
                    radius * 2 / density
            )];

            // 设置 mask 的路径
            circleMask.path = circlePath.CGPath;

            // 设置居中 position
            circleMask.position = CGPointMake(x, y);

            // 将圆形遮罩应用到 layerForDrawing
            layerForDrawing.mask = circleMask;
        }
    });
}

- (void)drawArc:(float)left
            top:(float)top
          right:(float)right
         bottom:(float)bottom
     startAngle:(float)startAngle
     sweepAngle:(float)sweepAngle
      useCenter:(BOOL)useCenter
          paint:(TMMComposeNativePaint *)paint {

    const CGFloat originX = self.translateX;
    const CGFloat originY = self.translateY;
    const CGFloat density = TMMComposeCoreDeviceDensity();
    const CGFloat strokeWidth = [paint strokeWidth];
    UIColor *paintColor = [paint colorFromColorValue];
    
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    uint64_t paramsHash = TMMComposeCoreHash8Floats(left, top, right, bottom, startAngle, sweepAngle, useCenter, paintHash);
    uint64_t finalHash = TMMComposeCoreHash3UInt64(originX, originY, paramsHash);
    
    TMMPictureRecorderAddCommand(self.pictureRecorder, 
                                 TMMNativeDrawingTypeArc,
                                 finalHash,
                                 ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {

        
        const CGRect layerFrame = CGRectMake((originX + left - strokeWidth / 2) / density,
                                             (originY + top - strokeWidth / 2) / density,
                                             (right - left + strokeWidth) / density,
                                             (bottom - top + strokeWidth)  / density);

        [(TMMNativeArcLayer *)layerForDrawing updateArc:layerFrame.size.width
                                                 height:layerFrame.size.height
                                             startAngle:startAngle
                                             sweepAngle:sweepAngle
                                              useCenter:useCenter
                                                  color:paintColor
                                            strokeWidth:strokeWidth / density];

        layerForDrawing.frame = layerFrame;
    });
    
}

- (void)drawPath:(TMMComposeNativePath *)path
           paint:(TMMComposeNativePaint *)paint {
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    uint64_t finalHash = TMMComposeCoreHash4Floats((float)[path dataHash], (float)paintHash, 0, 0);
    TMMComposeAdaptivedCanvasLayer *hostingLayer = self;
    const CGFloat density = TMMComposeCoreDeviceDensity();
    const CGFloat strokeWidth = [paint strokeWidth] / density;
    const CGFloat originX = hostingLayer.translateX / density;
    const CGFloat originY = hostingLayer.translateY / density;
    const CGFloat width = CGRectGetWidth(hostingLayer.frame) - originX;
    const CGFloat height = CGRectGetHeight(hostingLayer.frame) - originY;
    const CGRect layerFrame = CGRectMake(originX, originY, width, height);
    const TMMNativeDrawStrokeCap strokeCap = [paint strokeCap];
    const TMMNativeDrawPathOperation pathOperation = path.pathOperation;
    UIColor *paintColor = [paint colorFromColorValue];
    TMMPictureRecorderAddCommand(self.pictureRecorder, TMMNativeDrawingTypePath, finalHash, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                                                                              CALayer * _Nonnull layerForDrawing) {
        [(TMMNativeRoundRectLayer *)layerForDrawing updateUIBezierPath:[path bezierPath] strokeWidth:strokeWidth color:paintColor strokeCap:strokeCap pathOperation:pathOperation];
        layerForDrawing.frame = layerFrame;
    });
}

- (void)drawImage:(void *)imagePointer
   topLeftOffsetX:(float)topLeftOffsetX
   topLeftOffsetY:(float)topLeftOffsetY
            paint:(TMMComposeNativePaint *)paint {
    
}

- (void)drawTextSkBitmap:(intptr_t)skBitmap cacheKey:(int32_t)cacheKey width:(int)width height:(int)height {
    const CGFloat density = TMMComposeCoreDeviceDensity();
    const CGFloat translateX = self.translateX / density;
    const CGFloat translateY = self.translateY / density;
    const uint64_t finalHash = TMMComposeCoreHash6Floats(width, height, translateX, translateY, skBitmap, cacheKey);
    UIImage *image = TMMNativeComposeUIImageFromSkBitmap(skBitmap, cacheKey);
    TMMPictureRecorderAddCommand(self.pictureRecorder, TMMNativeDrawingTypeImageData, finalHash, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                                                                                   CALayer * _Nonnull layerForDrawing) {
        CGRect layerForDrawingFrame = CGRectMake(translateX, translateY, ceil(width / density), ceil(height / density));
        layerForDrawing.frame = layerForDrawingFrame;
        layerForDrawing.contentsGravity = kCAGravityTop;
        layerForDrawing.contentsScale = density;
        layerForDrawing.contents = (__bridge id)image.CGImage;
    });
}

/// 该方法会在 Kt 侧绘制文本的时候，命中缓存后直接调用
- (void)drawTextSkBitmapWithUIImagePtr:(intptr_t)imagePtr width:(int)width height:(int)height {
    const CGFloat density = TMMComposeCoreDeviceDensity();
    const CGFloat translateX = self.translateX / density;
    const CGFloat translateY = self.translateY / density;

    const uint64_t finalHash = TMMComposeCoreHash6Floats(width, height, translateX, translateY, imagePtr, 0);
    // 入参的 image 已经被从 TMMComposeMemoryCache 取出后 CFRetain 了，确保不会被释放
    TMMPictureRecorderAddCommand(self.pictureRecorder, TMMNativeDrawingTypeImageData, finalHash, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                                                                                   CALayer * _Nonnull layerForDrawing) {
        layerForDrawing.frame = CGRectMake(translateX, translateY, ceil(width / density), ceil(height / density));
        CFTypeRef cfImageRef = (CFTypeRef)imagePtr;
        UIImage *image = (__bridge UIImage *)cfImageRef;
        if (image) {
            layerForDrawing.contentsGravity = kCAGravityTop;
            layerForDrawing.contents = (__bridge id)image.CGImage;
            layerForDrawing.contentsScale = density;
            // 下面一行 release 对应着 TMMNativeComposeHasTextImageCache() 函数的 retain
            CFRelease(cfImageRef);
        } else {
            layerForDrawing.contents = nil;
        }
    });
}

- (void)asyncDrawIntoCanvas:(TMMNativeOneResultBlock)globalTask
                   cacheKey:(int32_t)cacheKey
                      width:(int)width
                     height:(int)height {
    const CGFloat density = TMMComposeCoreDeviceDensity();
    const CGFloat translateX = self.translateX / density;
    const CGFloat translateY = self.translateY / density;
    const uint64_t finalHash = TMMComposeCoreHash6Floats(width, height, translateX, translateY, cacheKey, 0);
    TMMPictureRecorderAddCommand(self.pictureRecorder, TMMNativeDrawingTypeImageData, finalHash, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                                                                                   TMMAsyncTaskLayer * _Nonnull layerForDrawing) {
        layerForDrawing.frame = CGRectMake(translateX, translateY, ceil(width / density), ceil(height / density));
        [layerForDrawing commitAsyncTask:globalTask density:density];
    });
}

- (intptr_t)imageFromImageBitmap:(intptr_t)imageBitmap cacheKey:(int32_t)cacheKey {
    UIImage *image = TMMNativeComposeUIImageFromSkBitmap(imageBitmap, cacheKey);
    CFTypeRef imageRef = (__bridge_retained CFTypeRef)image;
    return (intptr_t)imageRef;
}

- (void)drawImageRect:(void *)imagePointer
           srcOffsetX:(float)srcOffsetX
           srcOffsetY:(float)srcOffsetY
         srcSizeWidth:(int)srcSizeWidth
        srcSizeHeight:(int)srcSizeHeight
           dstOffsetX:(float)dstOffsetX
           dstOffsetY:(float)dstOffsetY
         dstSizeWidth:(int)dstSizeWidth
        dstSizeHeight:(int)dstSizeHeight
                paint:(TMMComposeNativePaint *)paint {
    if (dstSizeHeight == 0 || srcSizeHeight == 0) {
        return;
    }
    
    intptr_t address = (intptr_t)(imagePointer);
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    CGFloat translateX = self.translateX;
    CGFloat translateY = self.translateY;
    self.colorFilter = paint.colorFilter;

    const float floats[13] = {
        srcOffsetX,
        srcOffsetY,
        dstOffsetX,
        dstOffsetY,
        (float)address,
        (float)srcSizeWidth,
        (float)srcSizeHeight,
        (float)dstSizeWidth,
        (float)dstSizeHeight,
        (float)paintHash,
        translateX,
        translateY,
        self.blurRadius
    };
    uint64_t finalHash = TMMFNVHash(floats, sizeof(floats));
    TMMPictureRecorderAddCommand(self.pictureRecorder, 
                                 TMMNativeDrawingTypeImageRect,
                                 finalHash,
                                 ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer,
                                   TMMNativeColorFilterLayer * _Nonnull layerForDrawing) {

        const CGFloat density = TMMComposeCoreDeviceDensity();
        const CGRect layerFrame = CGRectMake((translateX + dstOffsetX) / density,
                                             (translateY + dstOffsetY) / density,
                                             dstSizeWidth / density,
                                             dstSizeHeight / density);
        CALayerContentsGravity gravity = kCAGravityResize;
        if (fabsf((float) dstSizeWidth / (float) dstSizeHeight - (float) srcSizeWidth / (float) srcSizeHeight) < 1e-7f) {
            gravity = kCAGravityResizeAspect;
        }
        layerForDrawing.frame = layerFrame;
        layerForDrawing.contentsGravity = gravity;
        [layerForDrawing updateColorFilter:hostingLayer.colorFilter
                                blurFilter:hostingLayer.blurFilter
                               renderImage:(CGImageRef)imagePointer];
    });
}

- (void)drawRawPoints:(NSArray <NSNumber *> *)points
                paint:(TMMComposeNativePaint *)paint {
    // 获取hash，辅助PictureRecord功能
    uint64_t pointHash = TMMFNVHashFloatArray(points);
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    uint64_t finalHash = TMMComposeCoreHash3UInt64(pointHash, paintHash, 0);

    // paint 会进行复用，不能保存使用，直接存储内部的值。
    float strokeSize = paint.strokeWidth;
    UIColor *color = [paint colorFromColorValue];
    TMMNativeDrawStrokeCap strokeCap = paint.strokeCap;

    const CGRect layerFrame = getLayerFrameFromArray(
            points,
            self.translateX,
            self.translateY,
            paint.strokeWidth);
    
    TMMPictureRecorderAddCommand(
            self.pictureRecorder,
            TMMNativeDrawingTypePoints,
            finalHash,
            ^(TMMComposeAdaptivedCanvasLayer *_Nonnull hostingLayer, CALayer *_Nonnull layerForDrawing) {

                [(TMMNativeDrawLayer *) layerForDrawing updatePoints:points strokeSize:strokeSize color:color strokeCap:strokeCap];

                layerForDrawing.frame = layerFrame;
                layerForDrawing.drawsAsynchronously = NO;
                [layerForDrawing setNeedsDisplay];
            });
}

CGRect getLayerFrameFromArray(NSArray <NSNumber *> *points, CGFloat translateX, CGFloat translateY, CGFloat strokeWidth) {
    
    if (points.count < 2) {
        return CGRectMake(0, 0, 0, 0);
    }
    const CGFloat density = TMMComposeCoreDeviceDensity();
    CGFloat minX, minY, maxX, maxY;
    minX = maxX = [points[0] floatValue];
    minY = maxY = [points[1] floatValue];
    for (NSUInteger i = 0; i < points.count && i + 1 < points.count; i += 2) {
        CGFloat x = points[i].floatValue;
        CGFloat y = points[i + 1].floatValue;
        
        if (x < minX) {
            minX = x;
        } else if (x > maxX) {
            maxX = x;
        }
        
        if (y < minY) {
            minY = y;
        } else if (y > maxY) {
            maxY = y;
        }
    }

    return CGRectMake(
            (translateX - strokeWidth / 2) / density,
            (translateY - strokeWidth / 2) / density,
            (maxX - minX + strokeWidth) / density,
            (maxY - minY + strokeWidth) / density
    );
}

- (void)drawVertices:(id)vertices
           blendMode:(TMMNativeDrawBlendMode)blendMode
               paint:(TMMComposeNativePaint *)paint {
    
}

- (void)blur:(float)radiusX radiusY:(float)radiusY {
    // 暂时只能支持一个方向
    self.blurRadius = radiusX;
}

- (void)enableZ {
    
}

- (void)disableZ {
    
}

- (void)beginDraw {
    TMMPictureRecorderStartRecording(self.pictureRecorder);
}

- (void)finishDraw {
    TMMPictureRecorderFinishRecording(self.pictureRecorder, self);
}

- (void)restore {
    TMMPictureRecorderRestore(self.pictureRecorder, self);
}

- (void)save {
    TMMPictureRecorderSave(self.pictureRecorder, self);
}

@end

