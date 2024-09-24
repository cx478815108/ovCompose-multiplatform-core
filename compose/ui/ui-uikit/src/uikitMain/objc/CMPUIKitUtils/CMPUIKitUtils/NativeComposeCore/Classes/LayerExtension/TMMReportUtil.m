//
//  TMMReportUtil.m
//  CMPUIKitUtils
//
//  Created by 陈雄 on 2024/9/24.
//

#import "TMMReportUtil.h"

@interface UIView (VideoReport)
@property (nonatomic, assign) BOOL vr_isCompose;
@end

void TMMComposeMarkViewForVideoReport(UIView *view) {
    if ([view respondsToSelector:@selector(setVr_isCompose:)]) {
        view.vr_isCompose = YES;
    }
}
