//
//  TMMCanvasViewProxy.h
//  CMPUIKitUtils
//
//  Created by 陈雄 on 2024/10/23.
//

#import <UIKit/UIKit.h>
#import "TMMNativeComposeAdaptivedCanvas.h"

NS_ASSUME_NONNULL_BEGIN

/// 该类的作用是避免 Kt 侧主动直接持有 UIView 或 CALayer，否则会出现不可预料的 crash
@interface TMMCanvasViewProxy : NSObject <TMMNativeComposeAdaptivedCanvas>

/// 获取内部的真实视图, kt 侧应该尽可能不去使用该接口
- (UIView *)view;

/// 直接添加一个 UIView , kt 侧应该尽可能不去使用该接口
/// - Parameter view: UIView
- (void)addSubview:(UIView *)view;

/// 获取内部的 paint
- (TMMComposeNativePaint *)paint;

/// 自身从视图树上移除
- (void)removeFromSuperview;

/// 设置 bounds
/// - Parameters:
///   - originX: originX
///   - originY: originY
///   - boundsWidth: boundsWidth
///   - boundsHeight: boundsHeight
- (void)setBounds:(float)originX
          originY:(float)originY
      boundsWidth:(float)boundsWidth
     boundsHeight:(float)boundsHeight;

/// 设置 center
/// - Parameters:
///   - centerX: centerX
///   - centerY: centerY
- (void)setCenter:(float)centerX centerY:(float)centerY;

/// 设置 layer 的锚点
/// - Parameters:
///   - pointX: pointX
///   - pointY: pointY
- (void)setAnchorPoint:(float)pointX pointY:(float)pointY;

/// 设置透明度 alpha
/// - Parameter alpha: float
- (void)setAlpha:(float)alpha;

/// 将自身带到视图的顶层
- (void)bringSelfToFront;

/// 设置是否隐藏
/// - Parameter hidden: BOOL
- (void)setHidden:(BOOL)hidden;

/// 设置是否裁剪子视图
/// - Parameter clipsToBounds: BOOL
- (void)setClipsToBounds:(BOOL)clipsToBounds;

/// 将传入的 proxy 的 layer 放入自身的 view 的 layer 中展示
/// - Parameter subproxy: TMMCanvasViewProxy
- (void)drawLayerWithSubproxy:(nullable TMMCanvasViewProxy *)subproxy;

/// 更新父节点，如果父节点不存在，则更新到 rootView 上
/// - Parameters:
///   - parentProxy: 父 parentProxy
///   - rootView: rootView
- (void)updateParentLayerWithParentProxy:(nullable TMMCanvasViewProxy *)parentProxy 
                                rootView:(UIView *)rootView;

/// 同步矩阵信息
- (void)applyTransformMatrix:(float)rotationX
                   rotationY:(float)rotationY
                   rotationZ:(float)rotationZ
                      scaleX:(float)scaleX
                      scaleY:(float)scaleY
                translationX:(float)translationX
                translationY:(float)translationY
                transformM34:(double)transformM34;


/// 设置阴影信息
- (void)setShadow:(float)shadowOpacity
    shadowOffsetX:(float)shadowOffsetX
    shadowOffsetY:(float)shadowOffsetY
     shadowRadius:(float)shadowRadius
       shadowPath:(CGPathRef)shadowPath
      shadowColor:(nullable UIColor *)shadowColor;

/// 清除 layer 的 阴影透明度
- (void)clearLayerShadowOpacity;

@end

NS_ASSUME_NONNULL_END
