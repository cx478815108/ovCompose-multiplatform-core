//
//  TMMNativeRenderCanvas.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/9.
//

#import <Foundation/Foundation.h>
#import "TMMNativeEnums.h"
#import "TMMComposeNativePaint.h"
#import "ITMMNativePictureRecorder.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativePath;
@class TMMNativeComposeMatrix;

/// 该接口用于适配 Compose 的 Canvas
@protocol TMMNativeComposeAdaptivedCanvas <ITMMNativePictureRecorder>

- (void)translate:(float)dx dy:(float)dy;

- (void)scale:(float)sx sy:(float)sy;

- (void)rotate:(float)degrees;

- (void)skew:(float)sx sy:(float)sy;

- (void)concat:(nullable TMMNativeComposeMatrix *)matrix;

- (void)clipRoundRect:(float)left
                  top:(float)top
                right:(float)right
               bottom:(float)bottom
 topLeftCornerRadiusX:(float)topLeftCornerRadiusX
 topLeftCornerRadiusY:(float)topLeftCornerRadiusY
topRightCornerRadiusX:(float)topRightCornerRadiusX
topRightCornerRadiusY:(float)topRightCornerRadiusY
bottomLeftCornerRadiusX:(float)bottomLeftCornerRadiusX
bottomLeftCornerRadiusY:(float)bottomLeftCornerRadiusY 
bottomRightCornerRadiusX:(float)bottomRightCornerRadiusX
bottomRightCornerRadiusY:(float)bottomRightCornerRadiusY;

- (void)clipRect:(float)left
             top:(float)top
           right:(float)right
          bottom:(float)bottom
          clipOp:(TMMNativeDrawClipOp)clipOp;

- (void)clipPath:(TMMComposeNativePath *)path
          clipOp:(TMMNativeDrawClipOp)clipOp;

- (void)blur:(float)radiusX radiusY:(float)radiusY;

- (void)enableZ;

- (void)disableZ;

/// ⚠️⚠️⚠️ 重要： Kt 侧 restore 后可以直接从 clipRect 变为 clipRoundRect，不同类型是互斥的
- (void)clearClip;

@end

NS_ASSUME_NONNULL_END
