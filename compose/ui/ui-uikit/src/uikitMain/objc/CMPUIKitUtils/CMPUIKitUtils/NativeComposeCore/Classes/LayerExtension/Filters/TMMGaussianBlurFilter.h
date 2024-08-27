//
//  TMMGaussianBlurFilter.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TMMGaussianBlurFilter : NSObject

@property (nonatomic, assign) CGFloat blurRadius;

- (CIFilter *)filter;

- (nullable UIImage *)filterImageWithImageRef:(CGImageRef)imageRef;

@end

NS_ASSUME_NONNULL_END
