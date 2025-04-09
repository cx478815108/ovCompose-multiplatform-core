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


#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@protocol TMMAnyItemDiffable

/// 两个对象共享相同的标识符，但并不相等，标识符一致，则在 Set 或者 Map 中 认为此对象存在
- (NSUInteger)diffIdentifier;

/// 判断两个共享标识符的对象是否相等
/// - Parameter object: id<IGListDiffable>
- (BOOL)isEqualToDiffableObject:(nullable id<TMMAnyItemDiffable>)object;

@end

NS_ASSUME_NONNULL_END
