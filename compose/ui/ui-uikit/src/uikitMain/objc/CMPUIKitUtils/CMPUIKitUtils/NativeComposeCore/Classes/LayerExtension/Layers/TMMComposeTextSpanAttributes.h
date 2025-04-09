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
#import "TMMNativeEnums.h"

#ifndef TMMComposeTextSpanAttributes_h
#define TMMComposeTextSpanAttributes_h

@interface TMMComposeTextSpanAttributes : NSObject
@property (nonatomic, assign) int start;
@property (nonatomic, assign) int end;
@property (nonatomic, assign) int fontSize;
@property (nonatomic, assign) UIFontWeight fontWeight;
@property (nonatomic, assign) float letterSpace;
@property (nonatomic, nullable, copy) NSString *fontFamily;
@property (nonatomic, assign) uint64_t foregroundColor;
@property (nonatomic, assign) uint64_t backgroundColor;
@property (nonatomic, assign) TMMNativeItalicType italicType;
@property (nonatomic, assign) TMMNativeTextDecorator textDecorator;

- (instancetype _Nonnull)initWithStart:(int)start
                                    end:(int)end
                               fontSize:(int)fontSize
                             fontWeight:(UIFontWeight)fontWeight
                            letterSpace:(float)letterSpace
                             fontFamily:(NSString *_Nullable)fontFamily
                        foregroundColor:(uint64_t)foregroundColor
                        backgroundColor:(uint64_t)backgroundColor
                             italicType:(TMMNativeItalicType)italicType
                          textDecorator:(TMMNativeTextDecorator)textDecorator;

- (void)processSpanTextAttributes:(NSMutableAttributedString *_Nonnull)string
                           uiFont:(UIFont*_Nonnull)uiFont
                           italic:(TMMNativeItalicType)parentItalic;

- (void)processSpanTextColor:(NSTextStorage *_Nonnull)storage;

@end


#endif /* TMMComposeTextSpanAttributes_h */
