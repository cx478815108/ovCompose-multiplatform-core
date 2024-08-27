//
//  TMMNativePictureRecorder.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/26.
//

#import <UIKit/UIKit.h>
#import "TMMComposeNativePaint.h"
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativePath;
@class TMMNativeComposeMatrix;

@protocol ITMMNativePictureRecorder <NSObject>

- (void)drawLayer:(CALayer *)layer;

- (void)drawLine:(float)pointX1
         pointY1:(float)pointY1
         pointX2:(float)pointX2
         pointY2:(float)pointY2
           paint:(TMMComposeNativePaint *)paint;

- (void)drawRect:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
           paint:(TMMComposeNativePaint *)paint;

- (void)drawRoundRect:(float)left
                  top:(float)top
                right:(float)right
               bottom:(float)bottom
              radiusX:(float)radiusX
              radiusY:(float)radiusY
                paint:(TMMComposeNativePaint *)paint;

- (void)drawOval:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
           paint:(TMMComposeNativePaint *)paint;

- (void)drawCircle:(float)centerX
           centerY:(float)centerY
            radius:(float)radius
             paint:(TMMComposeNativePaint *)paint;

- (void)drawArc:(float)left
            top:(float)top
          right:(float)right
         bottom:(float)bottom
     startAngle:(float)startAngle
     sweepAngle:(float)sweepAngle
      useCenter:(BOOL)useCenter
          paint:(TMMComposeNativePaint *)paint;

- (void)drawPath:(TMMComposeNativePath *)path
           paint:(TMMComposeNativePaint *)paint;

- (void)drawImageRect:(void *)imagePointer
           srcOffsetX:(float)srcOffsetX
           srcOffsetY:(float)srcOffsetY
         srcSizeWidth:(int)srcSizeWidth
        srcSizeHeight:(int)srcSizeHeight
           dstOffsetX:(float)dstOffsetX
           dstOffsetY:(float)dstOffsetY
         dstSizeWidth:(int)dstSizeWidth
        dstSizeHeight:(int)dstSizeHeight
                paint:(TMMComposeNativePaint *)paint;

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
         paragraphHashKey:(int32_t)paragraphHashKey;

- (void)updateContentsWithImage:(UIImage *)image
               paragraphHashKey:(int32_t )paragraphHashKey;

- (void)drawRawPoints:(NSArray <NSNumber *> *)points
        paint:(TMMComposeNativePaint *)paint;

- (void)drawVertices:(id)vertices
           blendMode:(TMMNativeDrawBlendMode)blendMode
               paint:(TMMComposeNativePaint *)paint;

- (void)beginDraw;

- (void)finishDraw;

- (void)restore;

- (void)save;

@end

NS_ASSUME_NONNULL_END
