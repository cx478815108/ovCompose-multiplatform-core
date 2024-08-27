//
//  TMMNativeNoAnimatonLayer.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/31.
//

#import "TMMNativeNoAnimatonLayer.h"
#import "TMMSharedLayerDelegate.h"
#import "CALayer+TMMLookInSupport.h"

@interface TMMNativeNoAnimatonLayer()
@property (nonatomic, copy) NSString *lookInDebugTitle;
@end

@implementation TMMNativeNoAnimatonLayer

- (instancetype)init {
    self = [super init];
    if (self) {
        // 必须这么搞... 才能完全断绝所有的隐式动画，暂时不知道什么原因
        [super setDelegate:TMMNoAnimationSharedLayerDelegate()];
    }
    return self;
}

- (void)setDelegate:(id<CALayerDelegate>)delegate {}

- (id<CALayerDelegate>)delegate {
    return TMMNoAnimationSharedLayerDelegate();
}

#pragma mark - debug
- (void)tmmcompose_setDebugTitle:(NSString *)debugTitle {
    self.lookInDebugTitle = debugTitle;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : [self.lookInDebugTitle length] > 0 ? self.lookInDebugTitle : @"Layer",
    };
}

@end
