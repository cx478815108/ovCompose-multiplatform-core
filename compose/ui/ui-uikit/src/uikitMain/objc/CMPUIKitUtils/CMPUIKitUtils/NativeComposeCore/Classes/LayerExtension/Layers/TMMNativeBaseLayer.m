//
//  TMMNativeBaseLayer.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/31.
//

#import "TMMNativeBaseLayer.h"
#import "CALayer+TMMLookInSupport.h"

@interface TMMNativeBaseLayer()
@property (nonatomic, copy) NSString *lookInDebugTitle;
@end

@implementation TMMNativeBaseLayer

#pragma mark - debug
- (void)tmmcompose_setDebugTitle:(NSString *)debugTitle {
    self.lookInDebugTitle = debugTitle;
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
            @"title": [self.lookInDebugTitle length] > 0 ? self.lookInDebugTitle : @"Layer",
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
