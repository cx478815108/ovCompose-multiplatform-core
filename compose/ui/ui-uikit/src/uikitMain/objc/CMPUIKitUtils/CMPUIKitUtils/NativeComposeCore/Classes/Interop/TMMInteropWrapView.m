//
//  InteropWrapView.m
//  CMPUIKitUtils
//
//  Created by 闫文静 on 2024/8/28.
//

#import "TMMInteropWrapView.h"
#import "TMMReportUtil.h"

@implementation TMMInteropWrapView

- (instancetype)init
{
    self = [super init];
    if (self) {
        TMMComposeMarkViewForVideoReport(self);
    }
    return self;
}

@end
