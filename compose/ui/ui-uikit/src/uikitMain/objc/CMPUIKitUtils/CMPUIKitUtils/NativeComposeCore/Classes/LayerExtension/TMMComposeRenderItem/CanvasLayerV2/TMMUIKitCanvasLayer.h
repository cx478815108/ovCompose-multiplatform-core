//
//  TMMUIKitCanvasLayer.h
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/27.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TMMUIKitCanvasLayer : CALayer

/// 准备被复用上屏了，应该在此处初始化一相关属性
- (void)prepareForReuse;

@end

NS_ASSUME_NONNULL_END
