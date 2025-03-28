//
//  InteropWrapView.m
//  CMPUIKitUtils
//
//  Created by 闫文静 on 2024/8/28.
//

#import "TMMInteropWrapView.h"
#import "TMMReportUtil.h"
#import "TMMInteropScrollView.h"

@interface TMMInteropWrapView()
@property (nonatomic, strong) TMMInteropScrollView *interopScrollView;
@end

@implementation TMMInteropWrapView

- (instancetype)init
{
    self = [super init];
    if (self) {
        TMMComposeMarkViewForVideoReport(self);
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self prepareForScrollViewIfNeeded];
}

- (void)prepareForScrollViewIfNeeded {
    if (!_interopScrollView) {
        return;
    }
    _interopScrollView.frame = self.bounds;
    if (self.subviews.count > 0 && self.subviews[0] != _interopScrollView) {
        [super sendSubviewToBack:_interopScrollView];
    }
}

- (void)addSubview:(UIView *)view {
    if (_interopScrollView) {
        [_interopScrollView addSubview:view];
    } else {
        [super addSubview:view];
    }
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *view = [super hitTest:point withEvent:event];
    if (view == self) {
        view = nil;
    }
    return view;
}

#pragma mark - public
- (void)bindComposeInteropContainer:(UIView *)view {
    [self.interopScrollView bindComposeInteropContainer:view];
}

- (TMMInteropScrollView *)interopScrollView {
    if (_interopScrollView) {
        return _interopScrollView;
    }
    _interopScrollView = [[TMMInteropScrollView alloc] init];
    // 这里需要直接调用父类的方法
    [super addSubview:_interopScrollView];
    return _interopScrollView;
}

@end
