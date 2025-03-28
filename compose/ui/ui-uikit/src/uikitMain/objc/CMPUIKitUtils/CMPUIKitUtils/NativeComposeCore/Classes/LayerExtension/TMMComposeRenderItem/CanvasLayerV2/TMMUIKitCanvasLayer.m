//
//  TMMUIKitCanvasLayer.m
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/27.
//

#import "TMMUIKitCanvasLayer.h"

@implementation TMMUIKitCanvasLayer

- (void)prepareForReuse {
    if (self.shadowColor) {
        self.shadowColor = [UIColor clearColor].CGColor;
    }

    if (self.shadowRadius > 0) {
        self.shadowRadius = 0;
    }
    
    if (self.shadowOpacity > 0) {
        self.shadowOpacity = 0;
    }
    
    if (self.shadowPath) {
        self.shadowPath = NULL;
    }
    if (!CGPointEqualToPoint(self.anchorPoint, CGPointMake(0.5, 0.5))) {
        self.anchorPoint = CGPointMake(0.5, 0.5);
    }
    self.transform = CATransform3DIdentity;
    if (!CGPointEqualToPoint(self.position, CGPointZero)) {
        self.position = CGPointZero;
    }
    if (self.cornerRadius != 0) {
        self.cornerRadius = 0;
    }
    if (self.mask) {
        self.mask = nil;
    }
    NSArray <CALayer *> *sublayers = self.sublayers;
    for (NSInteger i = sublayers.count - 1; i >= 0; i--) {
        [sublayers[i] removeFromSuperlayer];
    }
}

#pragma mark - lookin debug
- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"ViewLayer",
        @"properties" : @[
            @{
                @"title" : @"ViewLayer",
                @"valueType" : @"string", // 固定为这个就行
                @"section" : @"Layer 信息",
                @"value" : [NSString stringWithFormat:@"%@", self]
            }
        ]
    };
}

@end
