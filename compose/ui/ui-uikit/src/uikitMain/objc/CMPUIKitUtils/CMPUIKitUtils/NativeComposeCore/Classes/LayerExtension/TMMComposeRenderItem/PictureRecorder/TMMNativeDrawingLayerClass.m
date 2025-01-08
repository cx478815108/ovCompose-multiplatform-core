//
//  TMMNativeDrawingLayerClass.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/29.
//

#import "TMMNativeDrawingLayerClass.h"
#import "TMMNativeComposeGradientLayer.h"
#import "TMMNativeRoundRectLayer.h"
#import "TMMNativeDrawLayer.h"
#import "TMMNativeBaseLayer.h"
#import "TMMNativeLineLayer.h"
#import "TMMNativeCircleLayer.h"
#import "TMMNativeArcLayer.h"
#import "TMMNativeColorFilterLayer.h"
#import "TMMAsyncTaskLayer.h"

Class TMMDrawingLayerClassFromType(TMMNativeDrawingType type) {
    switch (type) {
        case TMMNativeDrawingTypeShaderRect:
        case TMMNativeDrawingTypeShaderCircle:
            return [TMMNativeComposeGradientLayer class];
        case TMMNativeDrawingTypeLine:
            return [TMMNativeLineLayer class];
        case TMMNativeDrawingTypeCircle:
            return [TMMNativeCircleLayer class];
        case TMMNativeDrawingTypePath:
            return [TMMNativeRoundRectLayer class];
        case TMMNativeDrawingTypePoints:
            return [TMMNativeDrawLayer class];
        case TMMNativeDrawingTypeArc:
            return [TMMNativeArcLayer class];
        case TMMNativeDrawingTypeImageRect:
            return [TMMNativeColorFilterLayer class];
        case TMMNativeDrawingTypeImageData:
            return [TMMAsyncTaskLayer class];
        default:
            return [TMMNativeBaseLayer class];
    }
}

NSString *NSStringFromTMMNativeDrawingType(TMMNativeDrawingType type) {
    switch (type) {
        case TMMNativeDrawingTypeRect:
            return @"Rect";
        case TMMNativeDrawingTypeShaderRect:
            return @"ShaderRect";
        case TMMNativeDrawingTypePath:
            return @"Path";
        case TMMNativeDrawingTypeShaderPath:
            return @"ShaderPath";
        case TMMNativeDrawingTypeLine:
            return @"Line";
        case TMMNativeDrawingTypeCircle:
            return @"Circle";
        case TMMNativeDrawingTypeShaderCircle:
            return @"ShaderCircle";
        case TMMNativeDrawingTypeImage:
            return @"Image";
        case TMMNativeDrawingTypeShaderImage:
            return @"ShaderImage";
        case TMMNativeDrawingTypeImageRect:
            return @"ImageRect";
        case TMMNativeDrawingTypeImageData:
            return @"ImageData";
        case TMMNativeDrawingTypeDrawLayer:
            return @"DrawLayer";
        case TMMNativeDrawingTypeOval:
            return @"Oval";
        case TMMNativeDrawingTypeShaderOval:
            return @"ShaderOval";
        case TMMNativeDrawingTypeArc:
            return @"Arc";
        case TMMNativeDrawingTypeShaderArc:
            return @"ShaderArc";
        default:
            return @"None";
    }
}
