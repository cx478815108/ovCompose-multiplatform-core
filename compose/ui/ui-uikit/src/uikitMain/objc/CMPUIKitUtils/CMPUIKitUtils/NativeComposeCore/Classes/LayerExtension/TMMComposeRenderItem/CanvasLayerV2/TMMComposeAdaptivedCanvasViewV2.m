//
//  TMMComposeAdaptivedCanvasViewV2.m
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/27.
//

#import "TMMComposeAdaptivedCanvasViewV2.h"
#import "TMMUIKitCanvasLayer.h"
#import "TMMUIKitPictureRecorder.h"
#import "UIViewUtils.h"

@interface TMMComposeAdaptivedCanvasViewV2()
@property (nonatomic, strong, nullable) NSMutableArray <UIView *> *frontViews;
@end

@implementation TMMComposeAdaptivedCanvasViewV2

+ (Class)layerClass {
    return [TMMUIKitCanvasLayer class];
}

- (void)prepareForReuse {
    if (self.hidden) {
        self.hidden = NO;
    }
    if (self.alpha < 1.0) {
        self.alpha = 1.0;
    }
    TMMCMPUIViewFastRemoveFromSuperview(self);
    NSArray<UIView *> *subviews = self.subviews;
    for (NSInteger i = subviews.count - 1; i >=0; i--) {
        TMMCMPUIViewFastRemoveFromSuperview(subviews[i]);
    }
    [(TMMUIKitCanvasLayer *)self.layer prepareForReuse];
}

#pragma mark - overwrite
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *view = [super hitTest:point withEvent:event];
    return view == self ? nil : view;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"ViewV2",
        @"properties" : @[
            @{
                @"title" : @"ViewV2 信息",
                @"valueType" : @"string",
                @"section" : @"ViewV2 详细信息",
                @"value" : [NSString stringWithFormat:@"%@", self]
            },
            @{
                @"title" : @"window 信息",
                @"valueType" : @"string",
                @"section" : @"window信息",
                @"value" : [NSString stringWithFormat:@"%@", self.window]
            }
        ]
    };
}

@end
