//
//  TMMComposeNativePaint.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/3.
//

#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// 该类将会在 Kotlin 侧进行初始化，并携带 Kotlin 侧的 Paint 信息，最终传递给 Native 侧使用
@interface TMMComposeNativePaint : NSObject

@property (nonatomic, assign) float alpha;
@property (nonatomic, assign) uint64_t colorValue;
@property (nonatomic, assign) TMMNativeDrawBlendMode blendMode;
@property (nonatomic, assign) TMMNativeDrawPaintingStyle style;
@property (nonatomic, assign) float strokeWidth;
@property (nonatomic, assign) TMMNativeDrawStrokeCap strokeCap;
@property (nonatomic, assign) TMMNativeDrawStrokeJoin strokeJoin;
@property (nonatomic, assign) float strokeMiterLimit;
@property (nonatomic, assign) TMMNativeDrawFilterQuality filterQuality;
@property (nonatomic, assign) BOOL isAntiAlias;
@property (nonatomic, strong, nullable) id shader;
@property (nonatomic, strong, nullable) id pathEffect;
@property (nonatomic, strong, nullable) id colorFilter;

/// 从 colorValue 中获取一个 UIColor
- (UIColor *)colorFromColorValue;

/// 准备复用
- (void)prepareForReuse;

@end

NS_ASSUME_NONNULL_END
