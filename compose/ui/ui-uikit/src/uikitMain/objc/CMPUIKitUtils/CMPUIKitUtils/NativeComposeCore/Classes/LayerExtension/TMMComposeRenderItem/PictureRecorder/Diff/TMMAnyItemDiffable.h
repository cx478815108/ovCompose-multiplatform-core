//
//  TMMAnyItemDiffable.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/2.
//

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
