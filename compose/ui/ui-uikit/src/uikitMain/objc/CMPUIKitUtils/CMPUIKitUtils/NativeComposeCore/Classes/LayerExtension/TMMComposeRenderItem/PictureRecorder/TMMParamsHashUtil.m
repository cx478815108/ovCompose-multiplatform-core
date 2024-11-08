//
//  TMMParamsHashUtil.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/20.
//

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
