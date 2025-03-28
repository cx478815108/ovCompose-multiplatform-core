//
//  TMMClipLayer.m
//  UIKitCanvas
//
//  Created by 陈雄 on 2025/3/4.
//

#import "TMMNativeClipLayer.h"

@implementation TMMNativeClipView

+ (Class)layerClass {
    return [TMMNativeClipLayer class];
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *view = [super hitTest:point withEvent:event];
    if (view == self) {
        view = nil;
    }
    return view;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
        @"title" : @"ClipView",
        @"properties" : @[
            @{
                @"title" : @"View 信息",
                @"valueType" : @"string",
                @"section" : @"ClipView 详细信息",
                @"value" : [NSString stringWithFormat:@"%@", self]
            },
            @{
                @"title" : @"window 信息",
                @"valueType" : @"string",
                @"section" : @"ClipView window信息",
                @"value" : [NSString stringWithFormat:@"%@", self.window]
            }
        ]
    };
}

@end

@implementation TMMNativeClipLayer

- (instancetype)init {
    if (self = [super init]) {
        [super setMasksToBounds:NO];
    }
    return self;
}

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)setMasksToBounds:(BOOL)masksToBounds {}

- (void)setCornerRadius:(CGFloat)cornerRadius {}

- (void)setBounds:(CGRect)bounds {}

- (void)setFrame:(CGRect)frame {
    [super setFrame:frame];
    CGPoint origin = frame.origin;
    [super setBounds:CGRectMake(origin.x, origin.y, frame.size.width, frame.size.height)];
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
            @"title": @"clip",
            @"properties": @[
                    @{
                            @"title": @"Layer 信息",
                            @"valueType": @"string",
                            @"section": @"Layer 详细信息",
                            @"value": [NSString stringWithFormat:@"%@", self]
                    }
            ]
    };
}


@end
