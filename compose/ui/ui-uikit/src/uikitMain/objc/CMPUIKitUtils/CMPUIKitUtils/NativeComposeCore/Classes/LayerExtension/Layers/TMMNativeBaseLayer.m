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


#import "TMMNativeBaseLayer.h"
#import "CALayer+TMMLookInSupport.h"

@interface TMMNativeBaseLayer()
@property (nonatomic, copy) NSString *lookInDebugTitle;
@end

@implementation TMMNativeBaseLayer

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

#pragma mark - debug
- (void)tmmcompose_setDebugTitle:(NSString *)debugTitle {
    self.lookInDebugTitle = debugTitle;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
            @"title": [self.lookInDebugTitle length] > 0 ? self.lookInDebugTitle : @"Layer",
            @"properties": @[
                    @{
                            @"title": @"Layer 信息",
                            @"valueType": @"string",
                            @"section": @"Layer 详细信息",
                            @"value": [NSString stringWithFormat:@"%@", self]
                    }
            ]
    };
}

@end

@implementation TMMCANoAnimationLayer

/// 重写去除 CALayer 的隐式动画 性能最好
- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

@end

@implementation TMMCANoAnimationShapeLayer

/// 重写去除 CALayer 的隐式动画 性能最好
- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

@end
