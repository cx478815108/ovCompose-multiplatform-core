//
//  TMMAsyncTaskLayer.h
//  CMPUIKitUtils
//
//  Created by krauschen on 2025/1/7.
//

#import <UIKit/UIKit.h>
#import "ITMMNativePictureRecorder.h"

NS_ASSUME_NONNULL_BEGIN

/// 目前应用于 Compose Skia 绘制文本过程中异步 paint
/// 异步 paint 过程中会设置fontFamily 等参数首帧渲染非常耗时，此外能接触 TMMComposeMemoryCache 淘汰频率高导致的重新阻塞式渲染
@interface TMMAsyncTaskLayer : CALayer

/// 提交异步 Paint 的任务
/// - Parameters:
///   - asyncTask: 异步 Paint 的任务
///   - density: density
- (void)commitAsyncTask:(TMMNativeOneResultBlock)asyncTask density:(float)density;

@end

NS_ASSUME_NONNULL_END
