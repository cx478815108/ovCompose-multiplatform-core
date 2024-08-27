//
//  TDFSignPost.m
//  ComponentKit
//
//  Created by 陈雄 on 2022/5/22.
//  Copyright © 2022 Tencent Inc. All rights reserved.
//

#import "TMMComposeSignPost.h"
#import <os/signpost.h>

#define TMMCOMPOSE_HAS_OS_SIGNPOST __has_include(<os/signpost.h>)

/*
  OSSignpostID：Apple 用来区分有重叠任务的标记 id，一般都会使用这个
  参考资料：https://devstreaming-cdn.apple.com/videos/wwdc/2018/405bjty1j94taqv8ii/405/405_measuring_performance_using_logging.pdf?dl=1
 
  os_signpost_id_make_with_id identifier 参数一样，
  则 os_signpost_id_t 一样
 */

/// Performance log
os_log_t _Nonnull TMMPerformanceLog(void);

#define TraceSPBegin(name, identifier, format, ...) {\
    if (@available(iOS 12.0, *)) {\
        os_log_t log = TMMPerformanceLog();\
        os_signpost_id_t spid = os_signpost_id_make_with_id(log, identifier);\
        os_signpost_interval_begin(log, spid, #name, format, ##__VA_ARGS__);\
    }\
}

#define TraceSPEnd(name, identifier, format, ...) {\
    if (@available(iOS 12.0, *)) {\
        os_log_t log = TMMPerformanceLog();\
        os_signpost_id_t spid = os_signpost_id_make_with_id(log, identifier);\
        os_signpost_interval_end(log, spid, #name, format, ##__VA_ARGS__);\
    }\
}

os_log_t _Nonnull TMMPerformanceLog(void) {
    static dispatch_once_t onceToken;
    static os_log_t logT;
    dispatch_once(&onceToken, ^{
        logT = os_log_create("compose", OS_LOG_CATEGORY_POINTS_OF_INTEREST);
    });
    return logT;
}

NS_INLINE char *stringFromSceneKind(NSInteger scene) {
    TMMNativeTraceScene type = (TMMNativeTraceScene)scene;
    switch (type) {
        case TMMNativeTraceSceneDrawFrame:
            return "drawFrame";
        default:
            return "none";
    }
}

#pragma mark - public
static NSString *DrawFrameIdentifier = @"DrawFrameIdentifier";

void TMMNativeTraceBegin(NSInteger scene, NSInteger frameId) {
    const char *string = stringFromSceneKind(scene);
    TraceSPBegin("iOSV2", DrawFrameIdentifier, "%s-%ld", string, frameId);
}

void TMMNativeTraceEnd(NSInteger scene, NSInteger frameId) {
    const char *string = stringFromSceneKind(scene);
    TraceSPEnd("iOSV2", DrawFrameIdentifier, "%s-%ld", string, frameId);
}
