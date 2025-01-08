//
//  UIView+CMP.h
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/12/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// UIView 添加子视图，该方法用于避免其他库 Hook 了 UIView 的 addSubview 作过多的逻辑导致卡顿
/// - Parameters:
///   - superview: 父视图
///   - subview: 子视图
FOUNDATION_EXTERN OS_ALWAYS_INLINE void TMMCMPUIViewFastAddSubview(UIView *superview, UIView *subview);

/// 将 UIView 从父视图移除，该方法用于避免其他库 Hook 了 UIView 的 removeFromSuperview 作过多的逻辑导致卡顿
/// - Parameters:
///   - view: 视图
FOUNDATION_EXTERN OS_ALWAYS_INLINE void TMMCMPUIViewFastRemoveFromSuperview(UIView *view);

/// 设置 UIView 的 hidden 属性，该方法用于避免其他库 Hook 了 UIView 的 setHidden 作过多的逻辑导致卡顿
/// - Parameters:
///   - view: 视图
///   - hidden: BOOL
FOUNDATION_EXTERN OS_ALWAYS_INLINE void TMMCMPUIViewFastSetHidden(UIView *view, BOOL hidden);

NS_ASSUME_NONNULL_END
