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

#pragma mark - CMPUIViewHookOptimization
@interface CMPUIViewHookOptimization : NSObject

@end

@implementation CMPUIViewHookOptimization

/// 单独抽出 optimization 方法，方便在其他地方更早的调用
+ (void)optimization {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // 存储原始的 addSubview 和 removeFromSuperview 的指针，即使后续被 hook，也不影响已记录的指针
        originAddSubviewIMP = (void *)class_getMethodImplementation([UIView class], @selector(addSubview:));
        removeFromSuperViewIMP = (void *)class_getMethodImplementation([UIView class], @selector(removeFromSuperview));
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
