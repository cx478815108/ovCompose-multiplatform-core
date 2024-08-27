//
//  CALayer+TMMLookInSupport.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/31.
//

#import <QuartzCore/QuartzCore.h>

NS_ASSUME_NONNULL_BEGIN

@interface CALayer (TMMLookInSupport)

- (void)tmmcompose_setDebugTitle:(NSString *)debugTitle;

@end

NS_ASSUME_NONNULL_END
