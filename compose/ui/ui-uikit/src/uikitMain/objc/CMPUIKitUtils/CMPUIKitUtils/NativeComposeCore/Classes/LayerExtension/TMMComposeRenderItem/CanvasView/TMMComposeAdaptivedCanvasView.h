//
//  TMMComposeRenderView.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/9.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativePaint;
@class TMMComposeAdaptivedCanvasLayer;
@protocol TMMNativeComposeAdaptivedCanvas;

@interface TMMComposeAdaptivedCanvasView : UIView

/// 获取里面的 canvas
- (TMMComposeAdaptivedCanvasLayer <TMMNativeComposeAdaptivedCanvas> *)adaptivedCanvas;

/// 使用Matrix变换UIView的矩阵，还原Compose中的Matrix操作
- (void)applyTransformMatrix:(float)rotationX
                   rotationY:(float)rotationY
                   rotationZ:(float)rotationZ
                      scaleX:(float)scaleX
                      scaleY:(float)scaleY
                translationX:(float)translationX
                translationY:(float)translationY
                transformM34:(double)transformM34;

@end

NS_ASSUME_NONNULL_END
