//
//  TMMCanvasViewProxy.m
//  CMPUIKitUtils
//
//  Created by 陈雄 on 2024/10/23.
//

#import "TMMCanvasViewProxy.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMComposeAdaptivedCanvasLayer+AdaptivedCanvas.h"
#import "TMMComposeNativePaint.h"

@interface TMMCanvasViewProxy()
@property (nonatomic, strong) TMMComposeAdaptivedCanvasLayer *adaptivedCanvas;
@property (nonatomic, strong) TMMComposeAdaptivedCanvasView *view;
@end

@implementation TMMCanvasViewProxy

- (instancetype)init
{
    self = [super init];
    if (self) {
        _view = [[TMMComposeAdaptivedCanvasView alloc] initWithFrame:CGRectZero];
        _adaptivedCanvas = (TMMComposeAdaptivedCanvasLayer *)_view.layer;
    }
    return self;
}

- (TMMComposeNativePaint *)paint {
    return _adaptivedCanvas.paint;
}

- (void)addSubview:(UIView *)view {
    [self.view addSubview:view];
}

- (void)removeFromSuperview {
    [self.view removeFromSuperview];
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
    ((CALayer *)self.adaptivedCanvas).anchorPoint = CGPointMake(pointX, pointY);
}

- (void)setAlpha:(float)alpha {
    self.view.alpha = alpha;
}

- (void)bringSelfToFront {
    [self.view.superview bringSubviewToFront:self.view];
}

- (void)setHidden:(BOOL)hidden {
    [self.view setHidden:hidden];
}

- (void)drawLayerWithSubproxy:(nullable TMMCanvasViewProxy *)subproxy {
    if (subproxy.adaptivedCanvas) {
        [self.adaptivedCanvas drawLayer:subproxy.adaptivedCanvas];
    }
}

- (void)updateParentLayerWithParentProxy:(nullable TMMCanvasViewProxy *)parentProxy rootView:(UIView *)rootView {
    UIView *superView = parentProxy.view ? parentProxy.view : rootView;
    if (superView != self.view.superview) {
        [self.view removeFromSuperview];
        [superView addSubview:self.view];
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
}

- (void)scale:(float)sx sy:(float)sy {
    [self.adaptivedCanvas scale:sx sy:sy];
}

- (void)rotate:(float)degrees {
    [self.adaptivedCanvas rotate:degrees];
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
    [self.adaptivedCanvas clipRect:left top:top right:right bottom:bottom clipOp:clipOp];
}

- (void)clipPath:(TMMComposeNativePath *)path
          clipOp:(TMMNativeDrawClipOp)clipOp {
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
}

- (void)drawLine:(float)pointX1
         pointY1:(float)pointY1
         pointX2:(float)pointX2
         pointY2:(float)pointY2
           paint:(TMMComposeNativePaint *)paint {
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
    [self.adaptivedCanvas drawRect:left top:top right:right bottom:bottom paint:paint];
}

- (void)drawRoundRect:(float)left
                  top:(float)top
                right:(float)right
               bottom:(float)bottom
              radiusX:(float)radiusX
              radiusY:(float)radiusY
                paint:(TMMComposeNativePaint *)paint {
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

- (void)drawImageWithData:(void *)data
               dataLength:(NSUInteger)dataLength
                    width:(size_t)width
                   height:(size_t)height
                 byteSize:(size_t)byteSize
            bytesPerPixel:(size_t)bytesPerPixel
         bitsPerComponent:(size_t)bitsPerComponent
                 rowBytes:(size_t )rowBytes
               bitmapInfo:(CGBitmapInfo)bitmapInfo
               colorSpace:(CGColorSpaceRef)colorSpace
         paragraphHashKey:(int32_t)paragraphHashKey {
    [self.adaptivedCanvas drawImageWithData:data
                                 dataLength:dataLength
                                      width:width
                                     height:height
                                   byteSize:byteSize
                              bytesPerPixel:bytesPerPixel
                           bitsPerComponent:bitsPerComponent
                                   rowBytes:rowBytes
                                 bitmapInfo:bitmapInfo
                                 colorSpace:colorSpace
                           paragraphHashKey:paragraphHashKey];
}

- (void)updateContentsWithImage:(UIImage *)image
               paragraphHashKey:(int32_t )paragraphHashKey {
    [self.adaptivedCanvas updateContentsWithImage:image paragraphHashKey:paragraphHashKey];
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
    [self.adaptivedCanvas beginDraw];
}

- (void)finishDraw {
    [self.adaptivedCanvas finishDraw];
}

- (void)restore {
    [self.adaptivedCanvas restore];
}

- (void)save {
    [self.adaptivedCanvas save];
}

- (void)dealloc {
    /*
     现象：在iPhone7Plus iOS 13.1.3 的系统上，iOSRenderCaseList 首页滑动一段时间后退出页面大概率 crash
     在线文档记录了堆栈：https://doc.weixin.qq.com/doc/w3_AP4A4QYkACkxKlHmXN2QpCTt7ZpSd?scode=AJEAIQdfAAojV6TBrvAP4A4QYkACk&isEnterEdit=1
     讨论：为避免 Kt 的对象在 GC 的时候，通过 kotlin::mm::ExtraObjectData::ReleaseAssociatedObject()对 TMMCanvasViewProxy 进行立即释放导致的 Crash
     TMMCanvasViewProxy 立即释放会让 self.view 和 self.adaptivedCanvas 也会被立即释放。
     猜测是在未来的某个时间，UIKit 又访问了该 UIView 对象的 CALayer 导致了野指针错误。目前先通过此方式再次进行避免
     */
    UIView *view = self.view;
    TMMComposeAdaptivedCanvasLayer *adaptivedCanvas = self.adaptivedCanvas;
    dispatch_async(dispatch_get_main_queue(), ^{
        // 这里调用什么方法无所谓，只需要在 block 捕获了 view 和 adaptivedCanvas 即可。注意两者均需要捕获
        [view setHidden:YES];
        [adaptivedCanvas setHidden:YES];
    });
}

@end
