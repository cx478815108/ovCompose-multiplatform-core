/*
 * Tencent is pleased to support the open source community by making tvCompose
 * available. Copyright (C) 2025 THL A29 Limited, a Tencent company. All rights
 * reserved.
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

#import "TMMComposeTextSpanAttributes.h"
#import "TMMNativeEnums.h"
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 保存 Compose 的 TextStyle 以及其他属性
@interface TMMComposeTextAttributes : NSObject

@property (nonatomic, assign) int fontSize;
@property (nonatomic, assign) NSTextAlignment align;
@property (nonatomic, assign) UIFontWeight fontWeight;
@property (nonatomic, assign) float lineHeight;
@property (nonatomic, assign) float letterSpace;
@property (nonatomic, assign) uint64_t foregroundColor;
@property (nonatomic, assign) uint64_t backgroundColor;

@property (nonatomic, assign) CGSize shadowOffset;
@property (nonatomic, assign) uint64_t shadowColor;
@property (nonatomic, assign) CGFloat shadowOpacity;
@property (nonatomic, assign) CGFloat shadowRadius;

@property (nonatomic, copy) NSString *content;
@property (nonatomic, assign) TMMNativeItalicType italicType;
@property (nonatomic, assign) TMMNativeTextDecorator textDecorator;
@property (nonatomic, nullable, copy) NSString *fontFamily;
@property (nonatomic, nullable, strong) NSArray<TMMComposeTextSpanAttributes *> *spanStyles;

/// 根据TMMComposeTextAttributes的属性创建UIFont对象
- (UIFont *)createUIFont;
/// 根据TMMComposeTextAttributes的属性创建ParagraphStyle对象
- (NSMutableParagraphStyle *)createParagraphStyle;

- (NSAttributedString *)attributeString;

- (UIColor *)finalShadowColor;
- (NSAttributedString *)truncationAttributedString;
@end

NS_ASSUME_NONNULL_END
