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

typedef intptr_t(^TMMNativeOneResultBlock)(void);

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

/// 对 Skbitmap 的文本图片绘制
/// - Parameters:
///   - skBitmap: skbitmap 的指针
///   - cacheKey: 缓存 key
///   - width: 图片的宽度
///   - height: 图片的高度
- (void)drawTextSkBitmap:(intptr_t)skBitmap
                cacheKey:(int32_t)cacheKey
                   width:(int)width
                  height:(int)height;

/// 根据缓存 key 对文本进行绘制
/// - Parameters:
///   - cacheKey: 缓存 key
///   - width: 图片的宽度
///   - height: 图片的高度
- (void)drawTextSkBitmapWithUIImagePtr:(intptr_t)imagePtr
                                 width:(int)width
                                height:(int)height;

/// 异步执行文本的绘制任务
/// - Parameters:
///   - globalTask: 由 Kt 侧传入的任务，将会在异步执行
///   - cacheKey: 文本的缓存 cache
///   - width: 文本图片的宽度
///   - height: 文本图片的高度
- (void)asyncDrawIntoCanvas:(TMMNativeOneResultBlock)globalTask
                   cacheKey:(int32_t)cacheKey
                      width:(int)width
                     height:(int)height;

/// 根据 Skia 的 bitmap 的 ptr 获取一个 UIImage
/// - Parameters:
///   - imageBitmap: imageBitmap
///   - cacheKey: 文本的缓存 cache
- (intptr_t)imageFromImageBitmap:(intptr_t)imageBitmap cacheKey:(int32_t)cacheKey;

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
