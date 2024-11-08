//
//  TMMDrawUtils.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/2.
//

#import <UIKit/UIKit.h>
#import "TMMNativeComposeAdaptivedCanvas.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeTextLayer;
@class TMMComposeNativePath;
@class TMMComposeNativePaint;
@class TMMLayerDrawOperation;
@class TMMNativeRoundRect;
@class TMMComposeAdaptivedCanvasView;
@class TMMComposeAdaptivedCanvasLayer;
 
/// 获取设备的 density
FOUNDATION_EXTERN inline float TMMComposeCoreDeviceDensity(void);

/// 从 Long 值中还原出 UIColor，该 Long 值是 Kotlin Compose 中的 Color.value
/// - Parameter colorValue: Long
FOUNDATION_EXTERN inline UIColor *TMMComposeCoreMakeUIColorFromULong(uint64_t colorValue);

/// 从 Paint 中直接获取 UIColor
/// - Parameter paint: TMMComposeNativePaint *
FOUNDATION_EXTERN inline UIColor *UIColorFromNativePaint(TMMComposeNativePaint *paint);

/// 从 Paint 上根据参数，计算出一个 hash
/// - Parameter paint: TMMComposeNativePaint *
FOUNDATION_EXTERN inline uint64_t TMMNativeDataHashFromPaint(TMMComposeNativePaint *paint);

/// 从 NSArray 上根据所有成员，计算出一个hash
FOUNDATION_EXTERN inline uint64_t TMMFNVHashFloatArray(NSArray<NSNumber *> *array);

/// 混排视图添加子视图，用于解决没有通过 PictureRecorder 添加子视图，导致的问题
FOUNDATION_EXTERN inline void TMMViewAddViewToFront(UIView *view, UIView *childView);

#pragma mark - Hash 计算
/// 计算 hash 值
FOUNDATION_EXTERN inline uint64_t TMMFNVHash(const void *data, size_t len);
FOUNDATION_EXTERN inline uint64_t TMMComposeCoreHash4Floats(float a, float b, float c, float d);
FOUNDATION_EXTERN inline uint64_t TMMComposeCoreHash6Floats(float a, float b, float c, float d, float e, float f);
FOUNDATION_EXTERN inline uint64_t TMMComposeCoreHash8Floats(float a, float b, float c, float d, float e, float f, float g, float h);

FOUNDATION_EXTERN inline uint64_t TMMComposeCoreHash3UInt64(uint64_t a, uint64_t b, uint64_t c);

FOUNDATION_EXTERN inline uint64_t TMMComposeCoreHashNSArray(NSArray *array);
#pragma mark - Native 对象创建

FOUNDATION_EXTERN TMMComposeAdaptivedCanvasView *TMMComposeAdaptivedCanvasViewCreate(void);

FOUNDATION_EXTERN TMMComposeNativePath *TMMComposeCoreNativeCreateNativePath(void);

FOUNDATION_EXTERN TMMLayerDrawOperation *TMMComposeCoreNativeCreateDrawOperation(void);

FOUNDATION_EXTERN TMMNativeRoundRect *TMMComposeCoreNativeCreateDefaultRoundRect(void);

FOUNDATION_EXTERN inline UIImage *_Nullable UIImageFromBitmapParams(void *data,
                                                                     NSUInteger dataLength,
                                                                     size_t width,
                                                                     size_t height,
                                                                     size_t byteSize,
                                                                     size_t bytesPerPixel,
                                                                     size_t bitsPerComponent,
                                                                     size_t rowBytes,
                                                                     CGBitmapInfo bitmapInfo);

FOUNDATION_EXTERN UIImage *_Nullable TMMDecodedImageFromPath(NSString *imagePath);

FOUNDATION_EXTERN void TMMNativeLogToKotlin(NSString *format, ...);

FOUNDATION_EXTERN TMMComposeTextLayer *TMMComposeTextCreate(void);

NS_ASSUME_NONNULL_END
