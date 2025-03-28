//
//  UIImage+TMMBlendMode.m
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/11/20.
//

#import "UIImage+TMMBlendMode.h"

NS_INLINE CGBlendMode CGBlendModeFromNativeDrawBlendMode(TMMNativeDrawBlendMode blendMode) {
    switch (blendMode) {
        case TMMNativeDrawBlendModeClear:
            return kCGBlendModeClear;
        case TMMNativeDrawBlendModeSrc:
            return kCGBlendModeCopy;
        case TMMNativeDrawBlendModeDst:
            return kCGBlendModeCopy;
        case TMMNativeDrawBlendModeSrcOver:
            return kCGBlendModeCopy;
        case TMMNativeDrawBlendModeDstOver:
            return kCGBlendModeDestinationOver;
        case TMMNativeDrawBlendModeSrcIn:
            return kCGBlendModeSourceIn;
        case TMMNativeDrawBlendModeDstIn:
            return kCGBlendModeDestinationIn;
        case TMMNativeDrawBlendModeSrcOut:
            return kCGBlendModeSourceOut;
        case TMMNativeDrawBlendModeSrcAtop:
            return kCGBlendModeSourceAtop;
        case TMMNativeDrawBlendModeDstAtop:
            return kCGBlendModeDestinationAtop;
        case TMMNativeDrawBlendModeXor:
            return kCGBlendModeXOR;
        case TMMNativeDrawBlendModeScreen:
            return kCGBlendModeScreen;
        case TMMNativeDrawBlendModeOverlay:
            return kCGBlendModeOverlay;
        case TMMNativeDrawBlendModeDarken:
            return kCGBlendModeDarken;
        case TMMNativeDrawBlendModeLighten:
            return kCGBlendModeLighten;
        case TMMNativeDrawBlendModeColorDodge:
            return kCGBlendModeColorDodge;
        case TMMNativeDrawBlendModeColorBurn:
            return kCGBlendModeColorBurn;
        case TMMNativeDrawBlendModeHardlight:
            return kCGBlendModeHardLight;
        case TMMNativeDrawBlendModeSoftlight:
            return kCGBlendModeSoftLight;
        case TMMNativeDrawBlendModeDifference:
            return kCGBlendModeDifference;
        case TMMNativeDrawBlendModeExclusion:
            return kCGBlendModeExclusion;
        case TMMNativeDrawBlendModeMultiply:
            return kCGBlendModeMultiply;
        case TMMNativeDrawBlendModeHue:
            return kCGBlendModeHue;
        case TMMNativeDrawBlendModeSaturation:
            return kCGBlendModeSaturation;
        case TMMNativeDrawBlendModeColor:
            return kCGBlendModeColor;
        case TMMNativeDrawBlendModeLuminosity:
            return kCGBlendModeLuminosity;
        default:
            return kCGBlendModeCopy;
    }
}

@implementation UIImage (TMMBlendMode)

- (UIImage *)tmmcompose_imageWithTintColor:(UIColor *)tintColor blendMode:(TMMNativeDrawBlendMode)blendMode {
    UIGraphicsBeginImageContextWithOptions(self.size, NO, self.scale);
        
    CGContextRef ctx = UIGraphicsGetCurrentContext();
    CGRect area = CGRectMake(0, 0, self.size.width, self.size.height);
    // Flip the image
    CGContextScaleCTM(ctx, 1, -1);
    CGContextTranslateCTM(ctx, 0, -area.size.height);
    CGContextDrawImage(ctx, area, self.CGImage);
    CGContextSaveGState(ctx);

    CGContextClipToMask(ctx, area, self.CGImage);
    CGContextSetFillColorWithColor(ctx, tintColor.CGColor);
    CGBlendMode cgBlendMode = CGBlendModeFromNativeDrawBlendMode(blendMode);
    CGContextSetBlendMode(ctx, cgBlendMode);
    
    CGContextFillRect(ctx, area);
    CGContextRestoreGState(ctx);
    UIImage *newImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return newImage;
}

@end
