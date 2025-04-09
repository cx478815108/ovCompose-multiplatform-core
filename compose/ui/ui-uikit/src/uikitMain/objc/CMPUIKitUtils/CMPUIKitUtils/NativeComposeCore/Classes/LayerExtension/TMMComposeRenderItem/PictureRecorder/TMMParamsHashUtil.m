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


#import "TMMParamsHashUtil.h"
#import "TMMDrawUtils.h"
#import "TMMComposeNativePaint.h"

NS_INLINE uint64_t TMMFinalHash(const void *data, size_t len, uint64_t p0) {
    uint64_t hash = TMMFNVHash(data, len);
    // 单独对 uint64_t 再算一次 hash
    hash ^= p0;
    hash *= 1099511628211ULL;
    return hash;
}

inline uint64_t TMMHashDrawCircle(TMMComposeNativePaint *paint,
                                  float centerX,
                                  float centerY,
                                  float radius,
                                  float translateX,
                                  float translateY,
                                  float width,
                                  float height) {
    const float floats[] = {
        centerX,
        centerY,
        radius,
        translateX,
        translateY,
        width,
        height
    };
    
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    return TMMFinalHash(floats, sizeof(floats), paintHash);
}


inline uint64_t TMMHashDrawLine(TMMComposeNativePaint *paint,
                                float pointX1,
                                float pointY1,
                                float pointX2,
                                float pointY2,
                                float originX,
                                float originY) {
    const float floats[] = {
        pointX1,
        pointY1,
        pointX2,
        pointY2,
        originX,
        originY
    };
    
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    return TMMFinalHash(floats, sizeof(floats), paintHash);
}


inline uint64_t TMMHashDrawRect(TMMComposeNativePaint *paint, 
                                float translateX,
                                float translateY,
                                float left,
                                float top,
                                float right,
                                float bottom) {
    const float floats[] = {
        translateX,
        translateY,
        left,
        top,
        right,
        bottom
    };
    
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    return TMMFinalHash(floats, sizeof(floats), paintHash);
}

inline uint64_t TMMHashDrawRoundRect(TMMComposeNativePaint *paint, 
                                     float translateX,
                                     float translateY,
                                     float left, float
                                     top, float right,
                                     float bottom,
                                     float radiusX,
                                     float radiusY) {
    const float floats[] = {
        translateX,
        translateY,
        radiusX,
        radiusY,
        left,
        top,
        right,
        bottom
    };
    
    uint64_t paintHash = TMMNativeDataHashFromPaint(paint);
    return TMMFinalHash(floats, sizeof(floats), paintHash);
}
