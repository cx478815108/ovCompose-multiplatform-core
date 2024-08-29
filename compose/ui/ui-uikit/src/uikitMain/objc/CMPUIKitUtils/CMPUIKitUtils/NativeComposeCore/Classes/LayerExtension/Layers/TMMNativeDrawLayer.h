//
//  TMMNativeRoundRectLayer.h
//  NativeComposeCore
//
//  Created by 加淼 on 2024/7/31.
//

#import <UIKit/UIKit.h>
#import "TMMComposeNativePaint.h"
#import "TMMNativeEnums.h"
#import "TMMNativeBaseLayer.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativePath;

@interface TMMNativeDrawLayer : TMMNativeBaseLayer

- (void)updatePoints:(NSArray <NSNumber *> *)points
          strokeSize:(float) strokeSize
               color:(UIColor *)color
           strokeCap:(TMMNativeDrawStrokeCap)strokeCap;

@end

NS_ASSUME_NONNULL_END
