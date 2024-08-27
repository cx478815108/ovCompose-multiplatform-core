//
//  TMMComposeAdaptivedCanvasLayer.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/9.
//

#import <UIKit/UIKit.h>
#import "TMMNativeComposeAdaptivedCanvas.h"
#import "TMMNativeGraphicsLayerScope.h"
#import "TMMNativePictureRecorder.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMNativePictureRecorder;
@class TMMGaussianBlurFilter;
@class TMMComposeNativePaint;

@interface TMMComposeAdaptivedCanvasLayer : CALayer

/// 用于记录单个 layer 内的所有的 translation
@property (nonatomic, assign) CGFloat translateX;
@property (nonatomic, assign) CGFloat translateY;
@property (nonatomic, assign) CGFloat blurRadius;

@property (nonatomic, strong, readonly) TMMComposeNativePaint *paint;

/// 默认值为空，如果当前 layer 开启了高斯模糊，则非空
@property (nonatomic, strong, readonly, nullable) TMMGaussianBlurFilter *blurFilter;

/// 内部的 C++ 的 PictureRecorder，会对绘制命令进行 Diff 优化。获取即初始化
@property (nonatomic, assign, readonly) TMMPictureRecorderRef pictureRecorder;

/// 辅助 debug 的标题
@property (nonatomic, copy, nullable) NSString *lookInDebugTitle;

@end

NS_ASSUME_NONNULL_END
