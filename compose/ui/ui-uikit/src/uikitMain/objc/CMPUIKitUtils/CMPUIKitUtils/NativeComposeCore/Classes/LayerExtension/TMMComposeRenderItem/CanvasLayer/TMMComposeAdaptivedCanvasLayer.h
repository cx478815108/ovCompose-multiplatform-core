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

@end

NS_ASSUME_NONNULL_END
