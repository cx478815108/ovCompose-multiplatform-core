//
//  TMMInteropWrapView.h
//  CMPUIKitUtils
//
//  Created by 闫文静 on 2024/8/28.
//


#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TMMInteropWrapView : UIView

/// 绑定 compose 的拦截事件的容器
/// - Parameter view: UIView
- (void)bindComposeInteropContainer:(UIView *)view;

@end

NS_ASSUME_NONNULL_END
