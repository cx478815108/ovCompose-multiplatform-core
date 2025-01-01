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

/// 标记是否能被 [TMMNativeDrawingCommand  removeDrawingLayer] 内部移除
@property (nonatomic, assign, readonly) BOOL canBeRemovedDuringReusing;

/// 使用Matrix变换UIView的矩阵，还原Compose中的Matrix操作
- (void)applyTransformMatrix:(float)rotationX
                   rotationY:(float)rotationY
                   rotationZ:(float)rotationZ
                      scaleX:(float)scaleX
                      scaleY:(float)scaleY
                translationX:(float)translationX
                translationY:(float)translationY
                transformM34:(double)transformM34;


/// 该方法将会一直将 view 存放在最前面，该方法添加的视图不会被 PictureRecorder 进行删除
/// - Parameter view: UIView
- (void)addViewToFront:(UIView *)view;

/// 该方法是在 layer 完成了 PictureRecorder 的操作后调用，主要用于再次调整视图的层级
- (void)layerDidFinishDraw;

/// 准备复用
- (void)prepareForReuse;

/// 进入复用池
- (void)enterReusePool;

@end

NS_ASSUME_NONNULL_END
