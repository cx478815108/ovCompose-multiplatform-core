/*
 * Tencent is pleased to support the open source community by making tvCompose available.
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


#import "OVCMPWeakAccessibilityContainer.h"

@interface OVCMPWeakAccessibilityContainer()

/// 内部弱引用外部传入的 accessibilityView
@property (nonatomic, weak) NSObject *weakAccessibilityView;

@end


@implementation OVCMPWeakAccessibilityContainer

+ (instancetype)accessibilityContainer {
    static NSObject *fakeObject = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        fakeObject = [NSObject new];
    });
    return [[OVCMPWeakAccessibilityContainer alloc] initWithAccessibilityContainer:fakeObject];
}

- (void)bindAccessibilityView:(NSObject *)accessibilityView {
    self.weakAccessibilityView = accessibilityView;
}

#pragma mark - container 协议

/// 返回 No 代表当前是一个 Container
- (BOOL)isAccessibilityElement {
    return NO;
}

/// 这里如果传入了，则固定返回未 1，这个容器只装 一个 accessibilityView
- (NSInteger)accessibilityElementCount {
    if (self.weakAccessibilityView) {
        return 1;
    }
    return 0;
}

/// 返回对应的 accessibilityView
- (id)accessibilityElementAtIndex:(NSInteger)index {
    if (index == 0 && self.weakAccessibilityView) {
        return self.weakAccessibilityView;
    }
    return nil;
}

/// 获取 accessibilityView 的 index
- (NSInteger)indexOfAccessibilityElement:(id)element {
    if (element == self.weakAccessibilityView) {
        return 0;
    }
    return NSNotFound;
}

/// 用于 KN 侧的 debug
- (NSString *)description {
    return [NSString stringWithFormat:@"%@ (view:%@)", [super description], self.weakAccessibilityView];
}

@end
