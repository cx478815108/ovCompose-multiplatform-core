/*
 * Tencent is pleased to support the open source community by making ovCompose available.
 * Copyright (C) 2025 THL A29 Limited, a Tencent company. All rights reserved.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#import <CoreText/CoreText.h>
#import <UIKit/UIKit.h>
#include <dlfcn.h>
 
/**
 * CTFontCopyVariationAxes provides the localized name of all axes, making it very slow.
 * This is unfortunate, its result is needed just to see if there are any axes at all.
 * To avoid calling internal APIs cache the result of CTFontCopyVariationAxes.
 * https://github.com/WebKit/WebKit/commit/1842365d413ed87868e7d33d4fad1691fa3a8129
 * https://bugs.webkit.org/show_bug.cgi?id=232690
 */

typedef CFArrayRef (*CTFontCopyVariationAxesInternalFunc)(CTFontRef font);

extern CFArrayRef OVMPCTFontCopyVariationAxesInternal(CTFontRef font) {
    static dispatch_once_t onceToken;
    static CTFontCopyVariationAxesInternalFunc _CTFontCopyVariationAxesInternalFunc = NULL;
    dispatch_once(&onceToken, ^{
        void *handle = dlopen("/System/Library/Frameworks/CoreText.framework/CoreText", RTLD_LAZY);
        if (handle) {
            _CTFontCopyVariationAxesInternalFunc = (CTFontCopyVariationAxesInternalFunc)dlsym(handle, "CTFontCopyVariationAxesInternal");
            dlclose(handle);
        }
    });
    
    if (_CTFontCopyVariationAxesInternalFunc != NULL) {
        return _CTFontCopyVariationAxesInternalFunc(font);
    }
    return CTFontCopyVariationAxes(font);
}

#pragma mark -
/// 暂时先默认为关
static bool gOVMPSkCTFontGetDataFontWeightMappingCrashFix = false;

/// CMPUtils 内部决定 Skia 内部是否走新逻辑，原因是 Skia 的 SkCTFontGetDataFontWeightMapping 内使用的 CoreText API 导致业务线上 ANR
/// - Parameter enable: 业务测作为开关使用的函数
extern void OVMPSkCTFontGetDataFontWeightMappingNewMappingSetEnable(bool enable) {
    gOVMPSkCTFontGetDataFontWeightMappingCrashFix = enable;
}

// 修改了 Skia 内部的源码，通过 extern 方式，让 skia 调用到这里决定使用新的 Mapping 函数
extern bool OVMPSkCTFontGetDataFontWeightMappingNewMappingEnable(void) {
    return gOVMPSkCTFontGetDataFontWeightMappingCrashFix;
}

// 修改了 Skia 内部的源码，通过 extern 方式，让 skia 调用到这里决定是否使用 Mapping 修复逻辑
extern bool OVMPSkCTFontGetDataFontWeightMappingFixEnable(void) {
    return gOVMPSkCTFontGetDataFontWeightMappingCrashFix;
}

/// 修改了 Skia 内部的源码，通过 extern 方式，让 skia 调用到这里决定使用新的 Mapping 数组，实际测试对文本渲染没有影响，
/// 这里开放该函数是为了后面找到新的权重替代逻辑
extern void OVMPSkCTFontGetDataFontWeightMapping(double outArray[11]) {
}

