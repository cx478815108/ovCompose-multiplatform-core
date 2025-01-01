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
@class TMMComposeNativeColorFilter;

@interface TMMComposeAdaptivedCanvasLayer : CALayer

/// 用于记录单个 layer 内的所有的 translation
@property (nonatomic, assign) CGFloat translateX;
@property (nonatomic, assign) CGFloat translateY;
@property (nonatomic, assign) CGFloat blurRadius;

@property (nonatomic, strong, readonly) TMMComposeNativePaint *paint;

/// 默认值为空，如果当前 layer 开启了高斯模糊，则非空
@property (nonatomic, strong, readonly, nullable) TMMGaussianBlurFilter *blurFilter;

/// 用来存储ColorFilter的信息，三种类型的ColorFilter都存储在这里了，目前看还没必要用三个类来表示。
@property (nonatomic, strong, nullable) TMMComposeNativeColorFilter *colorFilter;

/// 内部的 C++ 的 PictureRecorder，会对绘制命令进行 Diff 优化。获取即初始化
@property (nonatomic, assign, readonly) TMMPictureRecorderRef pictureRecorder;

/// 辅助 debug 的标题
@property (nonatomic, copy, nullable) NSString *lookInDebugTitle;

/// 准备被复用上屏了，应该在此处初始化一相关属性
- (void)prepareForReuse;

/// 进入复用池了
- (void)enterReusePool;

@end

NS_ASSUME_NONNULL_END
