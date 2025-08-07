/*
 * Tencent is pleased to support the open source community by making ovCompose available.
 * Copyright (C) 2025 THL A29 Limited, a Tencent company. All rights reserved.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#import "TMMInteropScrollView.h"
#import "TMMComposeAspects.h"
#import "ITMMCanvasViewProxy.h"
#import "TMMComposeAdaptivedCanvasViewV2.h"
#import "TMMComposeInjectCommonServiceImpl.h"
#import "TMMInteropBaseView.h"

static NSString* const gLogTag = @"TMMInteropScrollView";
static NSString* const gTabSwtich = @"ios_compose_ineropscrollview_tab";

@interface TMMInteropScrollView ()

/// Compose 根容器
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
- (void)setContentOffset:(CGPoint)contentOffset {
}

#pragma mark - private
- (void)processPanGestureRecognizer {
    NSError *error = nil;
    __weak TMMInteropScrollView *weakSelf = self;
    UIPanGestureRecognizer *panGesture = self.panGestureRecognizer;
    [panGesture
        tmm_compose_aspect_hookSelector:@selector(touchesBegan:withEvent:)
                            withOptions:(TMMComposeAspectPositionAfter)usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
                                __strong TMMInteropScrollView *strongSelf = weakSelf;
                                UIView *composeInteropContainer = strongSelf.composeInteropContainer;
                                if ([strongSelf ensureResponderChain]) {
                                    [composeInteropContainer touchesBegan:touches withEvent:event];
                                }
                            }
                                  error:&error];

    [panGesture
        tmm_compose_aspect_hookSelector:@selector(touchesMoved:withEvent:)
                            withOptions:(TMMComposeAspectPositionAfter)usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
                                __strong TMMInteropScrollView *strongSelf = weakSelf;
                                UIView *composeInteropContainer = strongSelf.composeInteropContainer;
                                if ([strongSelf ensureResponderChain]) {
                                    [composeInteropContainer touchesMoved:touches withEvent:event];
                                }
                            }
                                  error:&error];

    [panGesture
        tmm_compose_aspect_hookSelector:@selector(touchesCancelled:withEvent:)
                            withOptions:(TMMComposeAspectPositionAfter)usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
                                __strong TMMInteropScrollView *strongSelf = weakSelf;
                                UIView *composeInteropContainer = strongSelf.composeInteropContainer;
                                if ([strongSelf ensureResponderChain]) {
                                    [composeInteropContainer touchesCancelled:touches withEvent:event];
                                }
                            }
                                  error:&error];

    [panGesture
        tmm_compose_aspect_hookSelector:@selector(touchesEnded:withEvent:)
                            withOptions:(TMMComposeAspectPositionAfter)usingBlock:^(id<TMMComposeAspectInfo> info, NSSet *touches, UIEvent *event) {
                                __strong TMMInteropScrollView *strongSelf = weakSelf;
                                UIView *composeInteropContainer = strongSelf.composeInteropContainer;
                                if ([strongSelf ensureResponderChain]) {
                                    [composeInteropContainer touchesEnded:touches withEvent:event];
                                }
                            }
                                  error:&error];
}

- (BOOL)ensureResponderChain {
    // self.superview -> TMMInteropWrapView
    // self.superview.superview -> ViewV2
    // self.superview.superview.superview -> ViewV2.superview
    BOOL fix = [TMMComposeInjectCommonServiceImpl.sharedInstance tmm_getTabToggleIsOnKey:gTabSwtich defaultValue:NO];
    BOOL isAttached = YES;
    if (fix) {
        TMMComposeAdaptivedCanvasViewV2 *attachedParent = (TMMComposeAdaptivedCanvasViewV2 *)[self findCanvasView:self];
        if ([attachedParent isKindOfClass:[TMMComposeAdaptivedCanvasViewV2 class]]) {
            isAttached = attachedParent.isAttached;
        }
        NSString *logMsg = [NSString stringWithFormat:@"attachedParent:%@ isAttached:%d window:%d composeInteropContainer:%@  superview:%@",attachedParent, isAttached, !!self.window, self.composeInteropContainer, self.superview];
        [TMMComposeInjectCommonServiceImpl.sharedInstance tmm_logMessage:gLogTag message:logMsg];
        
        return isAttached && self.window != nil && self.composeInteropContainer && attachedParent.superview != nil;
    } else {
        TMMComposeAdaptivedCanvasViewV2 *attachedParent = (TMMComposeAdaptivedCanvasViewV2 *)self.superview.superview;
        if ([attachedParent isKindOfClass:[TMMComposeAdaptivedCanvasViewV2 class]]) {
            isAttached = attachedParent.isAttached;
        }
        return isAttached && self.window != nil && self.composeInteropContainer && self.superview.superview.superview != nil;
    }
}

- (UIView *)findCanvasView:(UIView *)view {
    if ([view isKindOfClass:[TMMComposeAdaptivedCanvasViewV2 class]]) {
        return view;
    }
    if ([view isKindOfClass:[TMMInteropBaseView class]] || !view) {
        return nil;
    }
    return [self findCanvasView:view.superview];
}

#pragma mark - public
- (void)bindComposeInteropContainer:(UIView *)view {
    if (self.composeInteropContainer != view) {
        self.composeInteropContainer = view;
    }
}

@end
