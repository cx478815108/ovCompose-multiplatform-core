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

NS_ASSUME_NONNULL_BEGIN

struct TMMNativeGraphicsLayerScopeTransform {
    float scaleX;
    float scaleY;
    float translationX;
    float translationY;
    float rotationX;
    float rotationY;
    float rotationZ;
};

struct TMMNativeGraphicsLayerScopeShadow {
    float shadowElevation;
    uint64_t ambientShadowColor;
    uint64_t spotShadowColor;
};

typedef struct TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransform;
typedef struct TMMNativeGraphicsLayerScopeShadow TMMNativeGraphicsLayerScopeShadow;

struct TMMNativeGraphicsLayerScope {
    BOOL clip;
    float alpha;
    TMMNativeGraphicsLayerScopeTransform transform;
    TMMNativeGraphicsLayerScopeShadow shadow;
};

typedef struct TMMNativeGraphicsLayerScope TMMNativeGraphicsLayerScope;

/// 创建一个默认的 TMMNativeGraphicsLayerScope 内部的 alpha 等有规定的默认值
FOUNDATION_EXTERN TMMNativeGraphicsLayerScope TMMNativeGraphicsLayerScopeDefaultMake(void);


FOUNDATION_EXTERN TMMNativeGraphicsLayerScopeShadow TMMNativeGraphicsLayerScopeShadowMake(float shadowElevation,
                                                                                          uint64_t ambientShadowColor,
                                                                                          uint64_t spotShadowColor);

FOUNDATION_EXTERN TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransformDefaultMake(void);
FOUNDATION_EXTERN TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransformMake(float scaleX,
                                                                                                float scaleY,
                                                                                                float translationX,
                                                                                                float translationY,
                                                                                                float rotationX,
                                                                                                float rotationY,
                                                                                                float rotationZ);

FOUNDATION_EXTERN CATransform3D CATransform3DFromGraphicsLayerScopeTransform(TMMNativeGraphicsLayerScopeTransform transform);

NS_ASSUME_NONNULL_END
