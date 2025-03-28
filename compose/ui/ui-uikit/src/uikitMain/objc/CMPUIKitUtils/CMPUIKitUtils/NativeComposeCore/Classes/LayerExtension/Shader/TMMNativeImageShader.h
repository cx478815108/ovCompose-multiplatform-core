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

@property (nonatomic, strong) UIImage *image;
@property (nonatomic, assign) TMMNativeTileMode tileModeX;
@property (nonatomic, assign) TMMNativeTileMode tileModeY;

@end

NS_ASSUME_NONNULL_END
