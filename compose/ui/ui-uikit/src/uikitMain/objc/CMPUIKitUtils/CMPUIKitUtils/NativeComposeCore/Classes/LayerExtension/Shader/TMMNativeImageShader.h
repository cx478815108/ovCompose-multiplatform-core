//
//  TMMNativeImageShader.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import "TMMNativeBasicShader.h"
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// 图片渐变
@interface TMMNativeImageShader : TMMNativeBasicShader

- (void)setImage:(id)image;
- (void)setTileModeX:(TMMNativeTileMode)tileModeX;
- (void)setTileModeY:(TMMNativeTileMode)tileModeY;

@end

NS_ASSUME_NONNULL_END
