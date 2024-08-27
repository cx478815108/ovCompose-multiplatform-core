//
//  TMMSharedLayerDelegate.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/31.
//

#import "TMMSharedLayerDelegate.h"


@interface TMMSharedLayerDelegate : NSObject <CALayerDelegate>

@end

@implementation TMMSharedLayerDelegate

- (nullable id<CAAction>)actionForLayer:(CALayer *)layer forKey:(NSString *)event {
    return [NSNull null];
}

@end

id <CALayerDelegate> TMMNoAnimationSharedLayerDelegate(void) {
    static TMMSharedLayerDelegate *delegate;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        delegate = [[TMMSharedLayerDelegate alloc] init];
    });
    return delegate;
}
