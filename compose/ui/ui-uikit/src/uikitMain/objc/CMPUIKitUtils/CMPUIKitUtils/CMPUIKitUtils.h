/*
 * Copyright 2023 The Android Open Source Project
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

#import <Foundation/Foundation.h>

//! Project version number for CMPUIKitUtils.
FOUNDATION_EXPORT double CMPUIKitUtilsVersionNumber;

//! Project version string for CMPUIKitUtils.
FOUNDATION_EXPORT const unsigned char CMPUIKitUtilsVersionString[];

#import "CMPViewController.h"
#import "CMPAccessibilityElement.h"
#import "CMPAccessibilityContainer.h"
#import "TMMComposeMemoryCache.h"
#import "TMMNativeComposeMatrix.h"
#import "TMMNativeGraphicsLayerScope.h"
#import "TMMGaussianBlurFilter.h"
#import "CALayer+TMMLookInSupport.h"
#import "TMMNativeCircleLayer.h"
#import "TMMNativeComposeGradientLayer.h"
#import "TMMNativeDrawLayer.h"
#import "TMMNativeLineLayer.h"
#import "TMMNativeNoAnimatonLayer.h"
#import "TMMNativeRoundRectLayer.h"
#import "TMMSharedLayerDelegate.h"
#import "TMMNativeBezierPathUtil.h"
#import "TMMNativeBasicShader.h"
#import "TMMNativeImageShader.h"
#import "TMMNativeLinearGradientShader.h"
#import "TMMNativeRadialGradientShader.h"
#import "TMMNativeSweepGradientShader.h"
#import "TMMComposeNativePaint.h"
#import "TMMComposeNativePath.h"
#import "ITMMNativePictureRecorder.h"
#import "TMMNativeComposeAdaptivedCanvas.h"
#import "TMMComposeAdaptivedCanvasLayer+AdaptivedCanvas.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMAnyItemDiffable.h"
#import "TMMNativeDrawingCommand.h"
#import "TMMNativeDrawingLayerClass.h"
#import "TMMNativePictureRecorder.h"
#import "TMMParamsHashUtil.h"
#import "TMMComposeTextLayer.h"
#import "TMMComposeSignPost.h"
#import "TMMDrawUtils.h"
#import "TMMNativeEnums.h"
#import "TMMNativeRoundRect.h"
