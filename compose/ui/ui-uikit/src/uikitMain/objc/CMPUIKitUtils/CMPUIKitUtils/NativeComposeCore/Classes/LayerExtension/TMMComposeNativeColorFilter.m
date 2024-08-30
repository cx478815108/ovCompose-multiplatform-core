#import "TMMComposeNativeColorFilter.h"
#import "TMMDrawUtils.h"

@implementation TMMComposeNativeColorFilter

- (nullable UIImage *)filterImageWithImageRef:(CGImageRef)imageRef
                                         size:(CGSize)size {
    
    if (_blendMode == TMMNativeDrawBlendModeDst) {
        return [UIImage imageWithCGImage:imageRef];
    }
    
    // 混合模式中的SRC
    CIImage *srcImage =  [self getColorImage:size];
    if (_blendMode == TMMNativeDrawBlendModeSrc) {
        return [UIImage imageWithCGImage:srcImage.CGImage];
    }
    
    // 混合模式中的DEST
    CIImage *dstImage = [CIImage imageWithCGImage:imageRef];
    
    // 获取输出图像
    CIImage *outputImage = [self blendImage:srcImage dstImage:dstImage];
    
    // 将输出CIImage转换回CGImage
    CIContext *ciContext = [CIContext contextWithOptions:nil];
    CGImageRef processedImageRef = [ciContext createCGImage:outputImage fromRect:[outputImage extent]];
    if (processedImageRef) {
        UIImage *image = [UIImage imageWithCGImage:processedImageRef];
        CFRelease(processedImageRef);
        return image;
    } else {
        // 采用原图兜底
        return [UIImage imageWithCGImage:imageRef];
    }
}

- (CIImage *)blendImage:(CIImage *)srcImage
               dstImage:(CIImage *)dstImage {
    // 创建一个滤镜
    CIFilter *blendFilter = [CIFilter filterWithName:[self filterNameForOpenGLBlendMode:_blendMode]];
    [blendFilter setValue:dstImage forKey:kCIInputBackgroundImageKey];
    [blendFilter setValue:srcImage forKey:kCIInputImageKey];
    // 获取输出图像
    return blendFilter.outputImage;
}

- (CIImage *)getColorImage:(CGSize)size {
    // 创建一个CIColorMatrix滤镜，以应用绿色滤镜
    // 创建一个 CGBitmapContext
    UIColor *color = [UIColor greenColor];
    UIGraphicsBeginImageContextWithOptions(size, YES, 0);
    CGContextRef context = UIGraphicsGetCurrentContext();
    // 设置填充颜色
    CGContextSetFillColorWithColor(context, TMMComposeCoreMakeUIColorFromULong(_colorValue).CGColor);
    // 填充矩形
    CGContextFillRect(context, CGRectMake(0,
                                          0,
                                          size.width,
                                          size.height));
    // 从位图上下文创建一个 CGImageRef
    CGImageRef colorImageRef = CGBitmapContextCreateImage(context);
    
    // 结束图形上下文
    UIGraphicsEndImageContext();
    return [CIImage imageWithCGImage:colorImageRef];
}

- (void)setColorFilterInfo:(TMMComposeNativeColorFilter * _Nonnull)colorFilter {
    _type = colorFilter.type;
    _blendMode = colorFilter.blendMode;
    _colorValue = colorFilter.colorValue;
}

- (NSString *)filterNameForOpenGLBlendMode:(TMMNativeDrawBlendMode)blendMode {
    switch (blendMode) {
        case TMMNativeDrawBlendModeClear:
            return @"CIClearBlendMode";
        case TMMNativeDrawBlendModeSrc:
        case TMMNativeDrawBlendModeDst:
            return nil;
        case TMMNativeDrawBlendModeSrcOver:
            return @"CISourceOverCompositing";
        case TMMNativeDrawBlendModeDstOver:
            return @"CIDestinationOverCompositing";
        case TMMNativeDrawBlendModeSrcIn:
            return @"CISourceInCompositing";
        case TMMNativeDrawBlendModeDstIn:
            return @"CIDestinationInCompositing";
        case TMMNativeDrawBlendModeSrcOut:
            return @"CISourceOutCompositing";
        case TMMNativeDrawBlendModeDstOut:
            return @"CIDestinationOutCompositing";
        case TMMNativeDrawBlendModeDstAtop:
            return @"CIDestinationAtopCompositing";
        case TMMNativeDrawBlendModeSrcAtop:
            return @"CISourceAtopCompositing";
        case TMMNativeDrawBlendModeXor:
            return @"CIXorCompositing";
        case TMMNativeDrawBlendModePlus:
            return @"CIAdditionCompositing";
        case TMMNativeDrawBlendModeModulate:
            return @"CIMultiplyCompositing";
        case TMMNativeDrawBlendModeScreen:
            return @"CIScreenBlendMode";
        case TMMNativeDrawBlendModeOverlay:
            return @"CIOverlayBlendMode";
        case TMMNativeDrawBlendModeDarken:
            return @"CIDarkenBlendMode";
        case TMMNativeDrawBlendModeLighten:
            return @"CILightenBlendMode";
        case TMMNativeDrawBlendModeColorDodge:
            return @"CIColorDodgeBlendMode";
        case TMMNativeDrawBlendModeColorBurn:
            return @"CIColorBurnBlendMode";
        case TMMNativeDrawBlendModeHardlight:
            return @"CIHardLightBlendMode";
        case TMMNativeDrawBlendModeSoftlight:
            return @"CISoftLightBlendMode";
        case TMMNativeDrawBlendModeDifference:
            return @"CIDifferenceBlendMode";
        case TMMNativeDrawBlendModeExclusion:
            return @"CIExclusionBlendMode";
        case TMMNativeDrawBlendModeMultiply:
            return @"CIMultiplyBlendMode";
        case TMMNativeDrawBlendModeHue:
            return @"CIHueBlendMode";
        case TMMNativeDrawBlendModeSaturation:
            return @"CISaturationBlendMode";
        case TMMNativeDrawBlendModeColor:
            return @"CIColorBlendMode";
        case TMMNativeDrawBlendModeLuminosity:
            return @"CILuminosityBlendMode";
        case TMMNativeDrawBlendModeUnknown:
        default:
            return nil;
    }
}


@end
