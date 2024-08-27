//
//  TMMNativeBasicShader.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import "TMMNativeBasicShader.h"

@implementation TMMNativeBasicShader

+ (instancetype)shader {
    return [[[self class] alloc] init];
}

- (uint64_t)propertyHash {
    return [self hash];
}

@end
