//
//  TMMImageTinitContentLayer.h
//  CMPUIKitUtils
//
//  Created by 陈雄 on 2025/3/18.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 该 Layer 单纯的使用 CALayer 的能力实现 tintColor，不涉及到对图片进行滤镜的处理
@interface TMMFastTintColorImageContentLayer : CALayer

/// 清除图片内容
- (void)clearContents;

/// 设置图片
/// - Parameters:
///   - image: 图片
///   - tintColor: 染色的颜色
- (void)setImage:(CGImageRef)image tintColor:(nullable UIColor *)tintColor;

@end

NS_ASSUME_NONNULL_END
