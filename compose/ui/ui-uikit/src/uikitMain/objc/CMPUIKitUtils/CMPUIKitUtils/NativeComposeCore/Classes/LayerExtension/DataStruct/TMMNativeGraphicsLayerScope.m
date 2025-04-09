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

#import "TMMNativeGraphicsLayerScope.h"

#define FLOAT_EQUAL(a, b) (ABS(a - b) < 0.00001)

TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransformDefaultMake(void) {
    return (TMMNativeGraphicsLayerScopeTransform){
        .scaleX = 1.0f,
        .scaleY = 1.0f,
    };
}

TMMNativeGraphicsLayerScopeShadow TMMNativeGraphicsLayerScopeShadowMake(float shadowElevation,
                                                                        uint64_t ambientShadowColor,
                                                                        uint64_t spotShadowColor) {
    return (TMMNativeGraphicsLayerScopeShadow){
        .shadowElevation = shadowElevation,
        .ambientShadowColor = ambientShadowColor,
        .spotShadowColor = spotShadowColor
    };
}

TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransformMake(float scaleX,
                                                                              float scaleY,
                                                                              float translationX,
                                                                              float translationY,
                                                                              float rotationX,
                                                                              float rotationY,
                                                                              float rotationZ) {
    return (TMMNativeGraphicsLayerScopeTransform){
        .scaleX = scaleX,
        .scaleY = scaleY,
        .translationX = translationX,
        .translationY = translationX,
        .rotationX = rotationX,
        .rotationY = rotationX,
        .rotationZ = rotationZ,
    };
}

TMMNativeGraphicsLayerScope TMMNativeGraphicsLayerScopeDefaultMake(void) {
    return (TMMNativeGraphicsLayerScope){
        .alpha = 1.0f,
        .transform = (TMMNativeGraphicsLayerScopeTransform){
            .scaleX = 1.0f,
            .scaleY = 1.0f,
        },
    };
}

CATransform3D CATransform3DFromGraphicsLayerScopeTransform(TMMNativeGraphicsLayerScopeTransform transform) {
    CATransform3D final = CATransform3DIdentity;
    
    const float scaleX = transform.scaleX;
    const float scaleY = transform.scaleY;
    const float translationY = transform.translationY;
    const float translationX = transform.translationX;
    const float rotationY = transform.rotationY;
    const float rotationZ = transform.rotationZ;
    const float rotationX = transform.rotationX;
    
    if (!FLOAT_EQUAL(scaleX, 1.0f) || !FLOAT_EQUAL(scaleY, 1.0f)) {
        final = CATransform3DScale(final, scaleX, scaleY, 1);
    }
    
    if (!FLOAT_EQUAL(translationX, 0) || !FLOAT_EQUAL(translationY, 0)) {
        final = CATransform3DTranslate(final, translationX, translationY, 0);
    }
    
    if (!FLOAT_EQUAL(rotationX, 0)) {
        final = CATransform3DRotate(final, rotationX * (M_PI / 180), 1, 0, 0);
    }
    
    if (!FLOAT_EQUAL(rotationY, 0)) {
        final = CATransform3DRotate(final, rotationY * (M_PI / 180), 0, 1, 0);
    }
    
    if (!FLOAT_EQUAL(rotationZ, 0)) {
        final = CATransform3DRotate(final, rotationZ * (M_PI / 180), 0, 0, 1);
    }
    return final;
}
