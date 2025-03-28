//
//  TMMNestedScrollContainer.m
//  NativeCompose
//
//  Created by krauscehn on 2024/6/25.
//

#import "TMMComposeAspects.h"
#import "TMMInteropScrollView.h"

@interface TMMInteropScrollView()
@property (nonatomic, weak) UIView *composeInteropContainer;
@end

@implementation TMMInteropScrollView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.bounces = NO;
        self.alwaysBounceVertical = NO;
        self.alwaysBounceHorizontal = NO;
        self.showsVerticalScrollIndicator = NO;
        self.showsHorizontalScrollIndicator = NO;
        self.backgroundColor = [UIColor clearColor];
        // 这一行非常重要，否则会导致给 composeInteropContainer 发送的事件不完整，可能断掉 end 事件
        self.contentSize = CGSizeMake(INT_MAX, INT_MAX);
        self.autoresizesSubviews = NO;
        [self processPanGestureRecognizer];
        self.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        if (@available(iOS 13.0, *)) {
            self.automaticallyAdjustsScrollIndicatorInsets = NO;
        }
    }
    return self;
}

#pragma mark - super overwrite
- (void)setContentOffset:(CGPoint)contentOffset {}

#pragma mark - private
- (void)processPanGestureRecognizer {
    NSError *error = nil;
    __weak TMMInteropScrollView *weakSelf = self;
    UIPanGestureRecognizer *panGesture = self.panGestureRecognizer;
    [panGesture tmm_compose_aspect_hookSelector:@selector(touchesBegan:withEvent:)
                                    withOptions:(TMMComposeAspectPositionAfter)
                                     usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
        __strong TMMInteropScrollView *strongSelf = weakSelf;
        UIView *composeInteropContainer = strongSelf.composeInteropContainer;
        if (strongSelf.superview && composeInteropContainer) {
            [composeInteropContainer touchesBegan:touches withEvent:event];
        }
    } error:&error];
    
    [panGesture tmm_compose_aspect_hookSelector:@selector(touchesMoved:withEvent:)
                                    withOptions:(TMMComposeAspectPositionAfter)
                                     usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
        __strong TMMInteropScrollView *strongSelf = weakSelf;
        UIView *composeInteropContainer = strongSelf.composeInteropContainer;
        if (strongSelf.superview && composeInteropContainer) {
            [composeInteropContainer touchesMoved:touches withEvent:event];
        }
    } error:&error];
    
    [panGesture tmm_compose_aspect_hookSelector:@selector(touchesCancelled:withEvent:)
                                    withOptions:(TMMComposeAspectPositionAfter)
                                     usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
        __strong TMMInteropScrollView *strongSelf = weakSelf;
        UIView *composeInteropContainer = strongSelf.composeInteropContainer;
        if (strongSelf.superview && composeInteropContainer) {
            UIView *composeInteropContainer = strongSelf.composeInteropContainer;
            [composeInteropContainer touchesCancelled:touches withEvent:event];
        }
    } error:&error];
    
    [panGesture tmm_compose_aspect_hookSelector:@selector(touchesEnded:withEvent:)
                                    withOptions:(TMMComposeAspectPositionAfter)
                                     usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
        __strong TMMInteropScrollView *strongSelf = weakSelf;
        UIView *composeInteropContainer = strongSelf.composeInteropContainer;
        if (strongSelf.superview && composeInteropContainer) {
            [composeInteropContainer touchesEnded:touches withEvent:event];
        }
    } error:&error];
}

#pragma mark - public
- (void)bindComposeInteropContainer:(UIView *)view {
    if (self.composeInteropContainer != view) {
        self.composeInteropContainer = view;
    }
}

@end
