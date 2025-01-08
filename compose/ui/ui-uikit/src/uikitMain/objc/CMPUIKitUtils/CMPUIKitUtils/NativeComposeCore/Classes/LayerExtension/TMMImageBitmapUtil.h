//
//  TMMImageBitmapUtil.h
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/12/12.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^TMMImageProvideBlock)(UIImage * _Nullable image);

/// 设置是否异步转换文本图片进行渲染
/// - Parameter async: bool
FOUNDATION_EXTERN void TMMNativeComposeTextSetShouldAsyncDecodeTextImage(bool async);

/// 获取是否异步进行文本图片渲染
FOUNDATION_EXTERN bool TMMNativeComposeGetShouldAsyncDecodeTextImage(void);

/// 从 SkBitmap 获取 Image 的 size
/// - Parameter skBitmapPtrAddress: 地址值
FOUNDATION_EXTERN CGSize TMMNativeComposeUIImageSizeFromSkBitmap(intptr_t skBitmapPtrAddress);

/// 根据 skBitmap 的地址同步创建一个 UIImage，cacheKey，如果存在缓存则直接返回
/// - Parameter skBitmapPtrAddress: 地址值
/// - Parameter cacheKey: 缓存 key
FOUNDATION_EXTERN UIImage * _Nullable TMMNativeComposeUIImageFromSkBitmap(intptr_t skBitmapPtrAddress, int32_t cacheKey);

/// 根据 skBitmap 的地址异步创建一个 UIImage，cacheKey，如果存在缓存则直接返回
/// - Parameters:
///   - skBitmapPtrAddress: 地址值
///   - cacheKey: 缓存 key
///   - provide: 异步回调的 block
FOUNDATION_EXTERN void TMMNativeComposeUIImageAsyncFromSkBitmap(intptr_t skBitmapPtrAddress, int32_t cacheKey, TMMImageProvideBlock provide);

/// 获取缓存的文本，文本不存在则返回 0，否则返回文本的 ptr 地址
/// - Parameter cacheKey: 缓存 key
FOUNDATION_EXTERN intptr_t TMMNativeComposeHasTextImageCache(int32_t cacheKey);

NS_ASSUME_NONNULL_END
