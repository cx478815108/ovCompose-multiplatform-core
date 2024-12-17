//
//  TMMGaussianBlurFilter.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/8/16.
//

#import "TMMGaussianBlurFilter.h"

static NSString *const gCIGaussianBlurFilterName = @"CIGaussianBlur";
static CGFloat const gBlurRadiusMinimumDiff = 0.01;

@interface TMMGaussianBlurFilter()
@property (nonatomic, strong) CIFilter *blurFilter;
@property (nonatomic, strong) UIImage *outputImage;
@property (nonatomic, assign) CGImageRef imageRefCache;
@property (nonatomic, strong) CIContext *ciContext;
@end

@implementation TMMGaussianBlurFilter

#pragma mark - public
- (void)setBlurRadius:(CGFloat)blurRadius {
    CGFloat diff = ABS(_blurRadius - blurRadius);
    _blurRadius = blurRadius;
    if (diff > gBlurRadiusMinimumDiff) {
        _imageRefCache = NULL;
        _outputImage = nil;
        [self.blurFilter setValue:@(blurRadius) forKey:kCIInputRadiusKey];
    }
}

- (CIFilter *)filter {
    return _blurFilter;
}

- (UIImage *)filterImageWithImageRef:(CGImageRef)imageRef {
    if (self.imageRefCache != imageRef && imageRef != NULL) {
        self.imageRefCache = imageRef;
        
        CIImage *ciImage = [CIImage imageWithCGImage:imageRef];
        [self.blurFilter setValue:ciImage forKey:kCIInputImageKey];
        
        // 获取处理后的图像
        CIImage *outputCIImage = [self.blurFilter outputImage];
        size_t width = CGImageGetWidth(imageRef);
        size_t height = CGImageGetHeight(imageRef);
        CGRect rect = CGRectMake(0, 0, width, height);
        CGImageRef processedImageRef = [self.ciContext createCGImage:outputCIImage fromRect:rect];
        if (processedImageRef) {
            UIImage *image = [UIImage imageWithCGImage:processedImageRef];
            CFRelease(processedImageRef);
            self.outputImage = image;
        } else {
            // 采用原图兜底
            self.outputImage = [UIImage imageWithCGImage:imageRef];
        }
    }
    return self.outputImage;
}

#pragma mark - getter
- (CIFilter *)blurFilter {
    if (_blurFilter) {
        return _blurFilter;
    }
    _blurFilter = [CIFilter filterWithName:gCIGaussianBlurFilterName];
    return _blurFilter;
}

- (CIContext *)ciContext {
    if (_ciContext) {
        return _ciContext;
    }
    // 传 nil 默认开启 GPU 处理图片
    _ciContext = [CIContext contextWithOptions:nil];
    return _ciContext;
}

@end
