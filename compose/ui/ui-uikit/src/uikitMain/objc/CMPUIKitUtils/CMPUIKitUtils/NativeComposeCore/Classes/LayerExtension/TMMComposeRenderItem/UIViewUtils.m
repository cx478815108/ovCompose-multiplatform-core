//
//  UIView+CMP.m
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/12/23.
//

#import "UIViewUtils.h"
#import <objc/runtime.h>

static void (*originAddSubviewIMP)(__unsafe_unretained id, SEL, id);
static void (*removeFromSuperViewIMP)(__unsafe_unretained id, SEL);
static void (*originSetHiddenIMP)(__unsafe_unretained id, SEL, BOOL);

#pragma mark - CMPUIViewHookOptimization
@interface CMPUIViewHookOptimization : NSObject

@end

@implementation CMPUIViewHookOptimization

/// 单独抽出 optimization 方法，方便在其他地方更早的调用
+ (void)optimization {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // 存储原始的 addSubview 和 removeFromSuperview 的指针，即使后续被 hook，也不影响已记录的指针
        Class cls = [UIView class];
        originAddSubviewIMP = (void *)class_getMethodImplementation(cls, @selector(addSubview:));
        removeFromSuperViewIMP = (void *)class_getMethodImplementation(cls, @selector(removeFromSuperview));
        originSetHiddenIMP = (void *)class_getMethodImplementation(cls, @selector(setHidden:));
    });
}

@end


#pragma mark - UIView
@interface UIView (CMP)
@end

@implementation UIView (CMP)

+ (void)load {
    [CMPUIViewHookOptimization optimization];
}

@end

void TMMCMPUIViewFastAddSubview(UIView *superview, UIView *subview) {
    originAddSubviewIMP(superview, @selector(addSubview:), subview);
}

void TMMCMPUIViewFastRemoveFromSuperview(UIView *view) {
    removeFromSuperViewIMP(view, @selector(removeFromSuperview));
}

void TMMCMPUIViewFastSetHidden(UIView *view, BOOL hidden) {
    originSetHiddenIMP(view, @selector(setHidden:), hidden);
}

BOOL TMMCMPUIViewShouldConsumeEvent(_Nullable id touchEvent, UIView *wrappingView) {
    NSArray *subviews = [wrappingView subviews];
    if (subviews.count == 0) {
        // 默认为消费
        return YES;
    }
    
    UIView *nativeView = subviews[0];
    if ([touchEvent isKindOfClass:[UIEvent class]] && [nativeView respondsToSelector:@selector(shouldConsumeComposeEvent:)]) {
        return [(id <TMMCMPUIViewMixEvent>)nativeView shouldConsumeComposeEvent:touchEvent];
    }
    // 默认为不消费
    return NO;
}
