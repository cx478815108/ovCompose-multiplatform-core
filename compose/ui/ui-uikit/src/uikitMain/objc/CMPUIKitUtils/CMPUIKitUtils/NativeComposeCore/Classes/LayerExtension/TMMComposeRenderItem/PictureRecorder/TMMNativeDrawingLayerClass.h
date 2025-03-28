//
//  TMMNativeDrawingLayerClass.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/29.
//

#import <Foundation/Foundation.h>
#import "TMMNativeEnums.h"

/// 根据对应的 Type 获取到渲染的 CALayer 的 Class
/// - Parameter type: TMMNativeDrawingType
FOUNDATION_EXTERN Class TMMDrawingLayerClassFromType(TMMNativeDrawingType type);

FOUNDATION_EXTERN OS_ALWAYS_INLINE Class TMMDrawingLayerClassFromTypeV2(TMMNativeDrawingType type);

/// 反射一个TMMNativeDrawingType 的字符串，目前仅用于 debug
/// - Parameter type: TMMNativeDrawingType
FOUNDATION_EXTERN NSString *NSStringFromTMMNativeDrawingType(TMMNativeDrawingType type);
