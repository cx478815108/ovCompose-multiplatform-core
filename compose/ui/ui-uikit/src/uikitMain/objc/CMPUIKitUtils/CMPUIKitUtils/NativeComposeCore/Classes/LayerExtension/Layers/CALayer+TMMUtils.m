//
//  CALayer+CALayer_TMMUtils.m
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2024/8/29.
//

#import "CALayer+TMMUtils.h"

@implementation CALayer (TMMUtils)

+ (CALayer *)tmm_Layer:(Class)layerClass withAnimations:(BOOL)implicitAnimations {
    CALayer *layer = [[layerClass alloc] init];
    if (!implicitAnimations) {
        layer.actions = [CALayer tmm_actionsToDisableAnimations];
    }
    return layer;
}

+ (NSDictionary<NSString *, id<CAAction>> *)tmm_actionsToDisableAnimations {
    static dispatch_once_t onceToken;
    static NSDictionary *disableActions = nil;
    dispatch_once(&onceToken, ^{
        disableActions = @{
            @"onOrderIn" : [NSNull null],
            @"onOrderOut" : [NSNull null],
            @"sublayers" : [NSNull null],
            @"contents" : [NSNull null],
            @"position" : [NSNull null],
            @"bounds" : [NSNull null],
            @"onLayout" : [NSNull null],
            @"hidden" : [NSNull null],
            @"opacity" : [NSNull null],
            @"frame" : [NSNull null],
            @"backgroundColor" : [NSNull null],
            @"path" : [NSNull null]
        };
    });
    return disableActions;
}

@end
