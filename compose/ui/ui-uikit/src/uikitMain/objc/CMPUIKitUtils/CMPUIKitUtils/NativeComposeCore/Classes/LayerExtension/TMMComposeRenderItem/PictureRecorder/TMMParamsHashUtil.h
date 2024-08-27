//
//  TMMParamsHashUtil.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/20.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativePaint;

/// 计算 drawCircle 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawCircle(TMMComposeNativePaint *paint,
                                                    float centerX,
                                                    float centerY,
                                                    float radius,
                                                    float translateX,
                                                    float translateY,
                                                    float width,
                                                    float height);

/// 计算 drawLine 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawLine(TMMComposeNativePaint *paint,
                                                  float pointX1,
                                                  float pointY1,
                                                  float pointX2,
                                                  float pointY2,
                                                  float originX,
                                                  float originY);

/// 计算 drawRect 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawRect(TMMComposeNativePaint *paint, 
                                                  float translateX,
                                                  float translateY,
                                                  float left, 
                                                  float top,
                                                  float right,
                                                  float bottom);

/// 计算 drawRoundRect 的入参 hash，用于 PictureRecorder diff
FOUNDATION_EXTERN inline uint64_t TMMHashDrawRoundRect(TMMComposeNativePaint *paint, 
                                                       float translateX,
                                                       float translateY,
                                                       float left,
                                                       float top,
                                                       float right,
                                                       float bottom,
                                                       float radiusX,
                                                       float radiusY);

NS_ASSUME_NONNULL_END
