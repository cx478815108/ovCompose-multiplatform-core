//
//  TMMNativeEnums.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/3.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, TMMNativeDrawPathFillType) {
    TMMNativeDrawPathFillTypeNonZero,
    TMMNativeDrawPathFillTypeEvenOdd,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawPathOperation) {
    TMMNativeDrawPathOperationDifference,
    TMMNativeDrawPathOperationIntersect,
    TMMNativeDrawPathOperationUnion,
    TMMNativeDrawPathOperationXor,
    TMMNativeDrawPathOperationReverseDifference,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawClipOp) {
    TMMNativeDrawClipOpDifference,
    TMMNativeDrawClipOpIntersect,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawPointMode) {
    TMMNativeDrawPointModePoints,
    TMMNativeDrawPointModeLines,
    TMMNativeDrawPointModePolygon,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawBlendMode) {
    TMMNativeDrawBlendModeClear,
    TMMNativeDrawBlendModeSrc,
    TMMNativeDrawBlendModeDst,
    TMMNativeDrawBlendModeSrcOver,
    TMMNativeDrawBlendModeDstOver,
    TMMNativeDrawBlendModeSrcIn,
    TMMNativeDrawBlendModeDstIn,
    TMMNativeDrawBlendModeSrcOut,
    TMMNativeDrawBlendModeDstOut,
    TMMNativeDrawBlendModeDstAtop,
    TMMNativeDrawBlendModeSrcAtop,
    TMMNativeDrawBlendModeXor,
    TMMNativeDrawBlendModePlus,
    TMMNativeDrawBlendModeModulate,
    TMMNativeDrawBlendModeScreen,
    TMMNativeDrawBlendModeOverlay,
    TMMNativeDrawBlendModeDarken,
    TMMNativeDrawBlendModeLighten,
    TMMNativeDrawBlendModeColorDodge,
    TMMNativeDrawBlendModeColorBurn,
    TMMNativeDrawBlendModeHardlight,
    TMMNativeDrawBlendModeSoftlight,
    TMMNativeDrawBlendModeDifference,
    TMMNativeDrawBlendModeExclusion,
    TMMNativeDrawBlendModeMultiply,
    TMMNativeDrawBlendModeHue,
    TMMNativeDrawBlendModeSaturation,
    TMMNativeDrawBlendModeColor,
    TMMNativeDrawBlendModeLuminosity,
    TMMNativeDrawBlendModeUnknown,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawPaintingStyle) {
    TMMNativeDrawPaintingStyleFill,
    TMMNativeDrawPaintingStyleStroke,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawStrokeCap) {
    TMMNativeDrawStrokeCapButt,
    TMMNativeDrawStrokeCapRound,
    TMMNativeDrawStrokeCapSquare,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawStrokeJoin) {
    // Joins between line segments form sharp corners.
    TMMNativeDrawStrokeJoinMiter,
    
    // Joins between line segments are semi-circular.
    TMMNativeDrawStrokeJoinRound,
    
    // Joins between line segments connect the corners of the butt ends of the
    // line segments to give a beveled appearance.
    TMMNativeDrawStrokeJoinBevel,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawFilterQuality) {
    TMMNativeDrawFilterQualityNone,
    TMMNativeDrawFilterQualityLow,
    TMMNativeDrawFilterQualityMedium,
    TMMNativeDrawFilterQualityHigh,
};

typedef NS_ENUM(NSInteger, TMMNativeTileMode) {
    TMMNativeTileModeClamp,
    TMMNativeTileModeRepeated,
    TMMNativeTileModeMirror,
    TMMNativeTileModeDecal,
};

typedef NS_ENUM(NSInteger, TMMNativeDrawingType) {
    TMMNativeDrawingTypeNone,
    TMMNativeDrawingTypeRect,
    TMMNativeDrawingTypeShaderRect,
    TMMNativeDrawingTypeLine,
    TMMNativeDrawingTypeShaderLine,
    TMMNativeDrawingTypeOval,
    TMMNativeDrawingTypeShaderOval,
    TMMNativeDrawingTypeCircle,
    TMMNativeDrawingTypeShaderCircle,
    TMMNativeDrawingTypeArc,
    TMMNativeDrawingTypeShaderArc,
    TMMNativeDrawingTypePath,
    TMMNativeDrawingTypeShaderPath,
    TMMNativeDrawingTypeImage,
    TMMNativeDrawingTypeShaderImage,
    TMMNativeDrawingTypeImageRect,
    TMMNativeDrawingTypeImageData,
    TMMNativeDrawingTypePoints,
    TMMNativeDrawingTypeShaderPoints,
    TMMNativeDrawingTypeRowPoints,
    TMMNativeDrawingTypeShaderRowPoints,
    TMMNativeDrawingTypeRowVertices,
    TMMNativeDrawingTypeShaderRowVertices,
    TMMNativeDrawingTypeDrawLayer,
};

typedef NS_ENUM(NSInteger, TMMNativeColorFilterType) {
    TMMNativeColorFilterTypeBlend,
    TMMNativeColorFilterTypeMatrix,
    TMMNativeColorFilterTypeLighting,
    TMMNativeColorFilterTypeUnknown
};

NS_ASSUME_NONNULL_END
