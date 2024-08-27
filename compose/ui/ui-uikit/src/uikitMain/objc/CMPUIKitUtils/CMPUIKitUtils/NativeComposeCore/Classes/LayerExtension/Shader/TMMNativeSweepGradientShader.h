//
//  TMMNativeSweepGradientShader.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/17.
//

#import "TMMNativeBasicShader.h"
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// Sweep 线性渐变的 shader，从 Kotlin 侧直接初始化
@interface TMMNativeSweepGradientShader : TMMNativeBasicShader

@property (nonatomic, assign) TMMNativeTileMode tileMode;
@property (nonatomic, assign, readonly) CGPoint center;
@property (nonatomic, strong, readonly) NSMutableArray <id> *colors;
@property (nonatomic, strong, readonly, nullable) NSArray <NSNumber *> *colorStops;

/// 设置渐变颜色的中心点, x、y 分开传值，可避免在 kotlin 侧创建小对象
- (void)setCenter:(float)centerX centerY:(float)centerY;

/// 添加渐变的颜色，直接添加，可避免在 kotlin 侧创建小对象
- (void)addColor:(float)colorRed colorGreen:(float)colorGreen colorBlue:(float)colorBlue colorAlpha:(float)colorAlpha;

/// 添加渐变颜色的 stop 值 ，可避免在 kotlin 侧创建小对象
- (void)addColorStops:(float)colorStop;

@end

NS_ASSUME_NONNULL_END
