//
//  处理绘图中ColorFilter的能力，与Compose中 androidx.compose.ui.graphics.ColorFilter能力对齐
//  包含了三种Filter能力，包含blend、matrix、lighting。
//
//  Created by 三水 on 2024/8/28.
//

#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// 该类将会在 Kotlin 侧进行初始化，并携带 Kotlin 侧的 Paint 信息，最终传递给 Native 侧使用
@interface TMMComposeNativeColorFilter : NSObject

@property (nonatomic, assign) TMMNativeColorFilterType type;

// TMMNativeColorFilterTypeBlend
@property (nonatomic, assign) uint64_t colorValue;
@property (nonatomic, assign) TMMNativeDrawBlendMode blendMode;

// TMMNativeColorFilterTypeMatrix
@property (nonatomic, assign) float *matrix;

// TMMNativeColorFilterTypeLighting
@property (nonatomic, assign) uint64_t multiply;
@property (nonatomic, assign) uint64_t add;

- (void)setColorFilterInfo:(TMMComposeNativeColorFilter * _Nonnull)colorFilter;

- (nullable UIImage *)filterImageWithImageRef:(CGImageRef)imageRef
                                         size:(CGSize)size;

- (NSString *)filterNameForOpenGLBlendMode:(TMMNativeDrawBlendMode)blendMode;

- (CIImage *)getColorImage:(CGSize)size;

- (CIImage *)blendImage:(CIImage *)srcImage
               dstImage:(CIImage *)dstImage;

@end

NS_ASSUME_NONNULL_END
