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

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 该类用来声明一个弱引用的 AccessibilityContainer
/// 用来解决 Compose 通过 UIKitView 嵌套 原生视图的时候，被嵌套的原生视图无法被 VoiceOver 识别的问题
@interface OVCMPWeakAccessibilityContainer : UIAccessibilityElement

/// 创建一个 OVCMPWeakAccessibilityContainer 实力
+ (instancetype)accessibilityContainer;

/// 绑定一个 accessibilityView
/// - Parameter accessibilityView: 通常是一个 UIView，当然也可以是一个
///   NSObject 实现了 AccessibilityContainer 的 NSObejct
- (void)bindAccessibilityView:(NSObject *)accessibilityView;

@end

NS_ASSUME_NONNULL_END
