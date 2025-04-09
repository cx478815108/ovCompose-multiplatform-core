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


#import "TMMCanvasViewProxy.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMComposeAdaptivedCanvasLayer+AdaptivedCanvas.h"
#import "TMMComposeNativePaint.h"
#import "UIViewUtils.h"

#define NSLog(...)

@interface TMMCanvasViewProxy()
@property (nonatomic, strong) TMMComposeAdaptivedCanvasLayer *adaptivedCanvas;
@property (nonatomic, strong) TMMComposeAdaptivedCanvasView *view;
@end

@implementation TMMCanvasViewProxy

- (instancetype)init
{
    self = [super init];
    if (self) {
        _view = [[TMMComposeAdaptivedCanvasView alloc] init];
        _adaptivedCanvas = (TMMComposeAdaptivedCanvasLayer *)_view.layer;
    }
    return self;
}

- (void)prepareForReuse {
    [(TMMComposeAdaptivedCanvasView *)self.view prepareForReuse];
}

- (TMMComposeNativePaint *)paint {
    return _adaptivedCanvas.paint;
}

- (void)addSubview:(UIView *)view {
    [self.view addSubview:view];
}

- (void)removeFromSuperView {
    TMMCMPUIViewFastRemoveFromSuperview(self.view);
}

- (void)setBounds:(float)originX
          originY:(float)originY
      boundsWidth:(float)boundsWidth
     boundsHeight:(float)boundsHeight {
    self.view.bounds = CGRectMake(originX, originY, boundsWidth, boundsHeight);
}

- (void)setCenter:(float)centerX centerY:(float)centerY {
    self.view.center = CGPointMake(centerX, centerY);
}

- (void)setAnchorPoint:(float)pointX pointY:(float)pointY {
    CGPoint newPoint = CGPointMake(pointX, pointY);
    if (!CGPointEqualToPoint(self.adaptivedCanvas.anchorPoint, newPoint)) {
        ((CALayer *)self.adaptivedCanvas).anchorPoint = newPoint;
    }
}

- (void)setAlpha:(float)alpha {
    self.view.alpha = alpha;
}

- (void)bringSelfToFront {
    [self.view.superview bringSubviewToFront:self.view];
}

- (void)setHidden:(BOOL)hidden {
    UIView *view = self.view;
    if (view.hidden != hidden) {
        TMMCMPUIViewFastSetHidden(view, hidden);
    }
}

- (void)drawLayerWithSubproxy:(nullable TMMCanvasViewProxy *)subproxy {
    if (subproxy.adaptivedCanvas) {
        [self.adaptivedCanvas drawLayer:subproxy.adaptivedCanvas];
    }
}

- (void)setParent:(nullable TMMCanvasViewProxy *)parentProxy {
    UIView *subview = self.view;
    UIView *superview = parentProxy.view;
    /*
     这里的 if 判断不仅仅是为了提升性能，更是为了避免 bug，原因是 view 如何反复地添加到相同的父 view 上，
     会被 remove 再 add，导致 viewPager 的某一些动画会闪烁
     */
    if (subview.superview != superview) {
        TMMCMPUIViewFastAddSubview(superview, subview);
    }
}

- (void)attachToRootView:(UIView *)rootView {
    if (self.view.superview != rootView) {
        TMMCMPUIViewFastAddSubview(rootView, self.view);
    }
}

- (void)applyTransformMatrix:(float)rotationX
                   rotationY:(float)rotationY
                   rotationZ:(float)rotationZ
                      scaleX:(float)scaleX
                      scaleY:(float)scaleY
                translationX:(float)translationX
                translationY:(float)translationY
                transformM34:(double)transformM34 {
    NSLog(@"[PV1] layer:%p applyTransformMatrix:(%lf, %lf, %lf)", self.adaptivedCanvas, rotationX, rotationY, rotationZ);
    [(TMMComposeAdaptivedCanvasView *)self.view applyTransformMatrix:rotationX
                          rotationY:rotationY
                          rotationZ:rotationZ
                             scaleX:scaleX
                             scaleY:scaleY
                       translationX:translationX
                       translationY:translationY
                       transformM34:transformM34];
}

- (void)setClipsToBounds:(BOOL)clipsToBounds {
    self.view.clipsToBounds = clipsToBounds;
}

- (void)setShadow:(float)shadowOpacity
    shadowOffsetX:(float)shadowOffsetX
    shadowOffsetY:(float)shadowOffsetY
     shadowRadius:(float)shadowRadius
       shadowPath:(CGPathRef)shadowPath
      shadowColor:(nullable UIColor *)shadowColor {
    CALayer *layer = self.adaptivedCanvas;
    layer.shadowColor = shadowColor.CGColor;
    layer.shadowRadius = shadowRadius;
    layer.shadowOffset = CGSizeMake(shadowOffsetX, shadowOffsetY);
    layer.shadowOpacity = shadowOpacity;
    layer.shadowPath = shadowPath;
}

- (void)clearLayerShadowOpacity {
    self.adaptivedCanvas.shadowOpacity = 0;
}

#pragma mark - TMMNativeComposeAdaptivedCanvas
- (void)translate:(float)dx dy:(float)dy {
    [self.adaptivedCanvas translate:dx dy:dy];
    NSLog(@"[PV1] layer:%p translate:(%lf, %lf)", self.adaptivedCanvas, dx, dy);
}

- (void)scale:(float)sx sy:(float)sy {
    [self.adaptivedCanvas scale:sx sy:sy];
    NSLog(@"[PV1] layer:%p scale:(%lf, %lf)", self.adaptivedCanvas, sx, sy);
}

- (void)rotate:(float)degrees {
    [self.adaptivedCanvas rotate:degrees];
    NSLog(@"[PV1] layer:%p rotate:(%lf)", self.adaptivedCanvas, degrees);
}

- (void)skew:(float)sx sy:(float)sy {
    [self.adaptivedCanvas skew:sx sy:sy];
}

- (void)concat:(nullable TMMNativeComposeMatrix *)matrix {
    [self.adaptivedCanvas concat:matrix];
}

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
    NSLog(@"[PV1] layer:%p clipRoundRect:(%lf,%lf, %lf, %lf, %lf)", self.adaptivedCanvas, left, top, right, bottom, topLeftCornerRadiusX);
    [self.adaptivedCanvas clipRoundRect:left
                                    top:top
                                  right:right
                                 bottom:bottom
                   topLeftCornerRadiusX:topLeftCornerRadiusX
                   topLeftCornerRadiusY:topLeftCornerRadiusY
                  topRightCornerRadiusX:topRightCornerRadiusX
                  topRightCornerRadiusY:topRightCornerRadiusY
                bottomLeftCornerRadiusX:bottomLeftCornerRadiusX
                bottomLeftCornerRadiusY:bottomLeftCornerRadiusY
               bottomRightCornerRadiusX:bottomRightCornerRadiusX
               bottomRightCornerRadiusY:bottomRightCornerRadiusY];
}

- (void)clipRect:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
          clipOp:(TMMNativeDrawClipOp)clipOp {
    NSLog(@"[PV1] layer:%p clipRoundRect:(left:%lf, top:%lf, right:%lf, bottom:%lf, clipOp:%ld)", self.adaptivedCanvas, left, top, right, bottom, clipOp);
    [self.adaptivedCanvas clipRect:left top:top right:right bottom:bottom clipOp:clipOp];
}

- (void)clipPath:(TMMComposeNativePath *)path
          clipOp:(TMMNativeDrawClipOp)clipOp {
    NSLog(@"[PV1] layer:%p clipPath:(path:%@)", self.adaptivedCanvas, path);
    [self.adaptivedCanvas clipPath:path clipOp:clipOp];
}

- (void)blur:(float)radiusX radiusY:(float)radiusY {
    [self.adaptivedCanvas blur:radiusX radiusY:radiusY];
}

- (void)enableZ {
    [self.adaptivedCanvas enableZ];
}

- (void)disableZ {
    [self.adaptivedCanvas disableZ];
}

- (void)clearClip {
    [self.adaptivedCanvas clearClip];
}

#pragma mark - ITMMNativePictureRecorder
- (void)drawLayer:(CALayer *)layer {
    [self.adaptivedCanvas drawLayer:layer];
    NSLog(@"[PV1] layer:%p drawLayer:(layer:%p)", self.adaptivedCanvas, layer);
}

- (void)drawLine:(float)pointX1
         pointY1:(float)pointY1
         pointX2:(float)pointX2
         pointY2:(float)pointY2
           paint:(TMMComposeNativePaint *)paint {
    NSLog(@"[PV1] layer:%p drawLine:(pointX1:%lf,...)", self.adaptivedCanvas, pointX1);
    [self.adaptivedCanvas drawLine:pointX1
                           pointY1:pointY1
                           pointX2:pointX2
                           pointY2:pointY2
                             paint:paint];
}

- (void)drawRect:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
           paint:(TMMComposeNativePaint *)paint {
    NSLog(@"[PV1] layer:%p drawRect:(left:%lf, top:%lf, right:%lf, bottom:%lf)", self.adaptivedCanvas, left, top, right, bottom);
    [self.adaptivedCanvas drawRect:left top:top right:right bottom:bottom paint:paint];
}

- (void)drawRoundRect:(float)left
                  top:(float)top
                right:(float)right
               bottom:(float)bottom
              radiusX:(float)radiusX
              radiusY:(float)radiusY
                paint:(TMMComposeNativePaint *)paint {
    NSLog(@"[PV1] layer:%p drawRoundRect:(left:%lf, top:%lf, right:%lf, bottom:%lf, radius:%lf)", self.adaptivedCanvas, left, top, right, bottom, radiusX);
    [self.adaptivedCanvas drawRoundRect:left
                                    top:top
                                  right:right
                                 bottom:bottom
                                radiusX:radiusX
                                radiusY:radiusY
                                  paint:paint];
}

- (void)drawOval:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
           paint:(TMMComposeNativePaint *)paint {
    [self.adaptivedCanvas drawOval:left top:top right:right bottom:bottom paint:paint];
}

- (void)drawCircle:(float)centerX
           centerY:(float)centerY
            radius:(float)radius
             paint:(TMMComposeNativePaint *)paint {
    [self.adaptivedCanvas drawCircle:centerX centerY:centerY radius:radius paint:paint];
}

- (void)drawArc:(float)left
            top:(float)top
          right:(float)right
         bottom:(float)bottom
     startAngle:(float)startAngle
     sweepAngle:(float)sweepAngle
      useCenter:(BOOL)useCenter
          paint:(TMMComposeNativePaint *)paint {
    [self.adaptivedCanvas drawArc:left
                              top:top
                            right:right
                           bottom:bottom
                       startAngle:startAngle
                       sweepAngle:sweepAngle
                        useCenter:useCenter
                            paint:paint];
}

- (void)drawPath:(TMMComposeNativePath *)path
           paint:(TMMComposeNativePaint *)paint {
    NSLog(@"[PV1] layer:%p drawPath:(path:%@)", self.adaptivedCanvas, path);
    [self.adaptivedCanvas drawPath:path paint:paint];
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
    [self.adaptivedCanvas drawImageRect:imagePointer
                             srcOffsetX:srcOffsetX
                             srcOffsetY:srcOffsetY
                           srcSizeWidth:srcSizeWidth
                          srcSizeHeight:srcSizeHeight
                             dstOffsetX:dstOffsetX
                             dstOffsetY:dstOffsetY
                           dstSizeWidth:dstSizeWidth
                          dstSizeHeight:dstSizeHeight
                                  paint:paint];
}

- (void)drawTextSkBitmap:(intptr_t)skBitmap cacheKey:(int)cacheKey width:(int)width height:(int)height {
    [self.adaptivedCanvas drawTextSkBitmap:skBitmap cacheKey:cacheKey width:width height:height];
}

- (void)drawTextSkBitmapWithUIImagePtr:(intptr_t)imagePtr width:(int)width height:(int)height {
    [self.adaptivedCanvas drawTextSkBitmapWithUIImagePtr:imagePtr width:width height:height];
}

- (void)asyncDrawIntoCanvas:(TMMNativeOneResultBlock)globalTask
                   cacheKey:(int32_t)cacheKey
                      width:(int)width
                     height:(int)height {
    [self.adaptivedCanvas asyncDrawIntoCanvas:globalTask cacheKey:cacheKey width:width height:height];
}

- (intptr_t)imageFromImageBitmap:(intptr_t)imageBitmap cacheKey:(int32_t)cacheKey {
    return [self.adaptivedCanvas imageFromImageBitmap:imageBitmap cacheKey:cacheKey];
}

- (void)drawRawPoints:(NSArray <NSNumber *> *)points
                paint:(TMMComposeNativePaint *)paint {
    [self.adaptivedCanvas drawRawPoints:points paint:paint];
}

- (void)drawVertices:(id)vertices
           blendMode:(TMMNativeDrawBlendMode)blendMode
               paint:(TMMComposeNativePaint *)paint {
    [self.adaptivedCanvas drawVertices:vertices blendMode:blendMode paint:paint];
}

- (void)beginDraw {
    NSLog(@"[PV1] layer:%p beginDraw---------", self.adaptivedCanvas);
    [self.adaptivedCanvas beginDraw];
}

- (void)finishDraw {
    [self.adaptivedCanvas finishDraw];
    NSLog(@"[PV1] layer:%p finishDraw---------", self.adaptivedCanvas);
}

- (void)restore {
    [self.adaptivedCanvas restore];
    NSLog(@"[PV1] layer:%p --->restore", self.adaptivedCanvas);
}

- (void)save {
    [self.adaptivedCanvas save];
    NSLog(@"[PV1] layer:%p --->save", self.adaptivedCanvas);
}

- (UIImage *)getCGImage {
    return [self captureViewToImage:self.view];
}

- (UIImage *)captureViewToImage:(UIView *)view {
    // 配置渲染参数
    UIGraphicsImageRendererFormat *format = [UIGraphicsImageRendererFormat defaultFormat];
    format.scale = view.layer.contentsScale; // 关键：匹配图层缩放因子
    format.opaque = view.opaque; // 保持透明度一致性
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc]
                                         initWithBounds:view.bounds
                                         format:format];

    return [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        // 坐标系修正（UIKit → CoreGraphics）
        CGContextRef cgContext = context.CGContext;
        CGContextSetAllowsAntialiasing(cgContext, YES); // 开启抗锯齿
        CGContextSetShouldAntialias(cgContext, YES);
        CGContextSetInterpolationQuality(cgContext, kCGInterpolationHigh);
        CGContextTranslateCTM(cgContext, 0, view.bounds.size.height);
        CGContextScaleCTM(cgContext, 1, -1);
        // Step 2: 执行X轴镜像变换
        CGContextTranslateCTM(cgContext, 0, view.bounds.size.height);
        CGContextScaleCTM(cgContext, 1.0, -1.0);
        // 渲染视图层级（包含子视图）
        [self.adaptivedCanvas renderInContext:cgContext];
    }];
}

- (NSString *)description {
    return [NSString stringWithFormat:@"<ViewProxy:%p, view:%p>",self, self.view];
}

@end
