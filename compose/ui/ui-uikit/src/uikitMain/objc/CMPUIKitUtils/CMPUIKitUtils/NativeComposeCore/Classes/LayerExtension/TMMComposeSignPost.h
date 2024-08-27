//
//  TMMComposeSignPost.h
//  Pods
//
//  Created by krauschen on 2022/5/21.
//  Copyright © 2022 Tencent Inc. All rights reserved.
//

#ifndef TMMCOMPOSESignPost_h
#define TMMCOMPOSESignPost_h

#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, TMMNativeTraceScene) {
    TMMNativeTraceSceneNone,
    TMMNativeTraceSceneDrawFrame,
};

FOUNDATION_EXTERN void TMMNativeTraceBegin(NSInteger scene, NSInteger frameId);
FOUNDATION_EXTERN void TMMNativeTraceEnd(NSInteger scene, NSInteger frameId);

#endif // TMMCOMPOSE_HAS_OS_SIGNPOST



