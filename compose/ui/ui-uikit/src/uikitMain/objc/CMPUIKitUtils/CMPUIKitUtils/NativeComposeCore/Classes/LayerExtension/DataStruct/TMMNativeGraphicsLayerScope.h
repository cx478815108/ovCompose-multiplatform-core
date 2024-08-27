//
//  TMMNativeGraphicsLayerScope.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/22.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

struct TMMNativeGraphicsLayerScopeTransform {
    float scaleX;
    float scaleY;
    float translationX;
    float translationY;
    float rotationX;
    float rotationY;
    float rotationZ;
};

struct TMMNativeGraphicsLayerScopeShadow {
    float shadowElevation;
    uint64_t ambientShadowColor;
    uint64_t spotShadowColor;
};

typedef struct TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransform;
typedef struct TMMNativeGraphicsLayerScopeShadow TMMNativeGraphicsLayerScopeShadow;

struct TMMNativeGraphicsLayerScope {
    BOOL clip;
    float alpha;
    TMMNativeGraphicsLayerScopeTransform transform;
    TMMNativeGraphicsLayerScopeShadow shadow;
};

typedef struct TMMNativeGraphicsLayerScope TMMNativeGraphicsLayerScope;

/// 创建一个默认的 TMMNativeGraphicsLayerScope 内部的 alpha 等有规定的默认值
FOUNDATION_EXTERN TMMNativeGraphicsLayerScope TMMNativeGraphicsLayerScopeDefaultMake(void);


FOUNDATION_EXTERN TMMNativeGraphicsLayerScopeShadow TMMNativeGraphicsLayerScopeShadowMake(float shadowElevation,
                                                                                          uint64_t ambientShadowColor,
                                                                                          uint64_t spotShadowColor);

FOUNDATION_EXTERN TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransformDefaultMake(void);
FOUNDATION_EXTERN TMMNativeGraphicsLayerScopeTransform TMMNativeGraphicsLayerScopeTransformMake(float scaleX,
                                                                                                float scaleY,
                                                                                                float translationX,
                                                                                                float translationY,
                                                                                                float rotationX,
                                                                                                float rotationY,
                                                                                                float rotationZ);

FOUNDATION_EXTERN CATransform3D CATransform3DFromGraphicsLayerScopeTransform(TMMNativeGraphicsLayerScopeTransform transform);

NS_ASSUME_NONNULL_END
