//
//  TMMNativeLinearGradientShader.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import "TMMNativeBasicShader.h"
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// 线性渐变的 shader，从 Kotlin 侧直接初始化
@interface TMMNativeLinearGradientShader : TMMNativeBasicShader

@property (nonatomic, assign) TMMNativeTileMode tileMode;
@property (nonatomic, assign, readonly) CGPoint from;
@property (nonatomic, assign, readonly) CGPoint to;
@property (nonatomic, strong, readonly) NSMutableArray <id> *colors;
@property (nonatomic, strong, readonly, nullable) NSArray <NSNumber *> *colorStops;

/// 设置渐变颜色的终止点, x、y 分开传值，可避免在 kotlin 侧创建小对象
- (void)setFrom:(float)offsetX offsetY:(float)offsetY;

/// 设置渐变颜色的终止点, x、y 分开传值，可避免在 kotlin 侧创建小对象
- (void)setTo:(float)offsetX offsetY:(float)offsetY;

/// 添加渐变的颜色，直接添加，可避免在 kotlin 侧创建小对象
- (void)addColor:(float)colorRed colorGreen:(float)colorGreen colorBlue:(float)colorBlue colorAlpha:(float)colorAlpha;

/// 添加渐变颜色的 stop 值，可避免在 kotlin 侧创建小对象
- (void)addColorStops:(float)colorStop;

@end

NS_ASSUME_NONNULL_END
