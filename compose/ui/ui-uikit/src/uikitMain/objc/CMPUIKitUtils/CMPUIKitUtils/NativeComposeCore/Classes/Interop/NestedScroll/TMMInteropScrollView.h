//
//  TMMNestedScrollContainer.h
//  NativeCompose
//
//  Created by krauscehn on 2024/6/25.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/**
通过对 UIScrollView 内部手势的 touch 事件拦截直接转发到 Compose 处理，解决
 Compose 滚动容器嵌套 Native 滚动容器的手势响应问题
 */
@interface TMMInteropScrollView : UIScrollView

/// 设置Compose 的处理事件的 root 视图
- (void)bindComposeInteropContainer:(UIView *)view;

@end

NS_ASSUME_NONNULL_END
