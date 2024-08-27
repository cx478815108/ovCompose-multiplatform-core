//
//  TMMNativeBasicShader.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TMMNativeBasicShader : NSObject

+ (instancetype)shader;

- (uint64_t)propertyHash;
@end

NS_ASSUME_NONNULL_END
