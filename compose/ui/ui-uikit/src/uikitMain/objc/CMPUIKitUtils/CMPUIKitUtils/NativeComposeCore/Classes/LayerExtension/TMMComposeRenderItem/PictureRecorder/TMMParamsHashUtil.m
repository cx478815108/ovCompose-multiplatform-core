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
    const float floats[9] = {
        centerX,
        centerY,
        radius,
        [paint strokeWidth],
        [paint style],
        translateX,
        translateY,
        width,
        height
    };
    return TMMFinalHash(floats, sizeof(floats), [paint colorValue]);
}


inline uint64_t TMMHashDrawLine(TMMComposeNativePaint *paint,
                                float pointX1,
                                float pointY1,
                                float pointX2,
                                float pointY2,
                                float originX,
                                float originY) {
    const float floats[8] = {
        pointX1,
        pointY1,
        pointX2,
        pointY2,
        [paint strokeWidth],
        [paint strokeCap],
        originX,
        originY
    };
    return TMMFinalHash(floats, sizeof(floats), [paint colorValue]);
}


inline uint64_t TMMHashDrawRect(TMMComposeNativePaint *paint, 
                                float translateX,
                                float translateY,
                                float left,
                                float top,
                                float right,
                                float bottom) {
    const float floats[9] = {
        translateX,
        translateY,
        left,
        top,
        right,
        bottom,
        [paint strokeWidth],
        [paint style],
    };
    return TMMFinalHash(floats, sizeof(floats), [paint colorValue]);
}

inline uint64_t TMMHashDrawRoundRect(TMMComposeNativePaint *paint, 
                                     float translateX,
                                     float translateY,
                                     float left, float
                                     top, float right,
                                     float bottom,
                                     float radiusX,
                                     float radiusY) {
    const float floats[11] = {
        translateX,
        translateY,
        radiusX,
        radiusY,
        left,
        top,
        right,
        bottom,
        [paint strokeWidth],
        [paint style],
    };
    return TMMFinalHash(floats, sizeof(floats), [paint colorValue]);
}
