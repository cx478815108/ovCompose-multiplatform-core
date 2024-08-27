//
//  TMMNativeRoundRectLayer.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/16.
//

#import <UIKit/UIKit.h>
#import "TMMNativeNoAnimatonLayer.h"
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativePath;
@class TMMComposeNativePaint;

@interface TMMNativeRoundRectLayer : TMMNativeNoAnimatonLayer

- (void)updatePath:(TMMComposeNativePath *)path paint:(TMMComposeNativePaint *)paint;

- (void)updateUIBezierPath:(UIBezierPath *)path 
               strokeWidth:(CGFloat)strokeWidth
                     color:(UIColor *)color
                 strokeCap:(TMMNativeDrawStrokeCap)strokeCap;

@end

NS_ASSUME_NONNULL_END
