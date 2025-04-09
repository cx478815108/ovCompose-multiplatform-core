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


#import <Foundation/Foundation.h>
#import "TMMNativeEnums.h"

/// 根据对应的 Type 获取到渲染的 CALayer 的 Class
/// - Parameter type: TMMNativeDrawingType
FOUNDATION_EXTERN Class TMMDrawingLayerClassFromType(TMMNativeDrawingType type);

FOUNDATION_EXTERN OS_ALWAYS_INLINE Class TMMDrawingLayerClassFromTypeV2(TMMNativeDrawingType type);

/// 反射一个TMMNativeDrawingType 的字符串，目前仅用于 debug
/// - Parameter type: TMMNativeDrawingType
FOUNDATION_EXTERN NSString *NSStringFromTMMNativeDrawingType(TMMNativeDrawingType type);
