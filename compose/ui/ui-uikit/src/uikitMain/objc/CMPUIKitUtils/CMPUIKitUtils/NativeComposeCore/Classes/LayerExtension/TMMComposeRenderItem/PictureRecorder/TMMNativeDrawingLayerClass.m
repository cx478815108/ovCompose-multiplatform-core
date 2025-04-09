/*
 * Tencent is pleased to support the open source community by making tvCompose available.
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


#import "TMMNativeDrawingLayerClass.h"
#import "TMMNativeComposeGradientLayer.h"
#import "TMMNativeRoundRectLayer.h"
#import "TMMNativeDrawLayer.h"
#import "TMMNativeBaseLayer.h"
#import "TMMNativeLineLayer.h"
#import "TMMNativeCircleLayer.h"
#import "TMMNativeArcLayer.h"
#import "TMMNativeColorFilterLayer.h"
#import "TMMAsyncTaskLayer.h"
#import "TMMNativeClipLayer.h"
#import "TMMNativeLineGradientLayer.h"
#import "TMMImageDisplayLayer.h"

// 老的 PictureRecordr 不再进行维护了，这里不会再新增 layer 或者替换 layer 了请指向
Class TMMDrawingLayerClassFromType(TMMNativeDrawingType type) {
    switch (type) {
        case TMMNativeDrawingTypeShaderRect:
        case TMMNativeDrawingTypeShaderCircle:
            return [TMMNativeComposeGradientLayer class];
        case TMMNativeDrawingTypeLine:
            return [TMMNativeLineLayer class];
        case TMMNativeDrawingTypeShaderLine:
            return [TMMNativeLineGradientLayer class];
        case TMMNativeDrawingTypeCircle:
            return [TMMNativeCircleLayer class];
        case TMMNativeDrawingTypePath:
            return [TMMNativeRoundRectLayer class];
        case TMMNativeDrawingTypePoints:
            return [TMMNativeDrawLayer class];
        case TMMNativeDrawingTypeArc:
            return [TMMNativeArcLayer class];
        case TMMNativeDrawingTypeImageRect:
            return [TMMNativeColorFilterLayer class];
        case TMMNativeDrawingTypeClip:
            return [TMMNativeClipLayer class];
        case TMMNativeDrawingTypeImageData:
            return [TMMAsyncTaskLayer class];
        default:
            return [TMMNativeBaseLayer class];
    }
}

Class TMMDrawingLayerClassFromTypeV2(TMMNativeDrawingType type) {
    switch (type) {
        case TMMNativeDrawingTypeShaderRect:
        case TMMNativeDrawingTypeShaderCircle:
        case TMMNativeDrawingTypeShaderPath:
            return [TMMNativeComposeGradientLayer class];
        case TMMNativeDrawingTypeLine:
            return [TMMNativeLineLayer class];
        case TMMNativeDrawingTypeShaderLine:
            return [TMMNativeLineGradientLayer class];
        case TMMNativeDrawingTypeCircle:
            return [TMMNativeCircleLayer class];
        case TMMNativeDrawingTypePath:
            return [TMMNativeRoundRectLayer class];
        case TMMNativeDrawingTypePoints:
            return [TMMNativeDrawLayer class];
        case TMMNativeDrawingTypeArc:
            return [TMMNativeArcLayer class];
        case TMMNativeDrawingTypeImageRect:
            return [TMMImageDisplayLayer class];
        case TMMNativeDrawingTypeClip:
            return [TMMNativeClipLayer class];
        case TMMNativeDrawingTypeImageData:
            return [TMMAsyncTaskLayer class];
        default:
            return [TMMNativeBaseLayer class];
    }
}

NSString *NSStringFromTMMNativeDrawingType(TMMNativeDrawingType type) {
    switch (type) {
        case TMMNativeDrawingTypeRect:
            return @"Rect";
        case TMMNativeDrawingTypeShaderRect:
            return @"ShaderRect";
        case TMMNativeDrawingTypePath:
            return @"Path";
        case TMMNativeDrawingTypeShaderPath:
            return @"ShaderPath";
        case TMMNativeDrawingTypeLine:
            return @"Line";
        case TMMNativeDrawingTypeCircle:
            return @"Circle";
        case TMMNativeDrawingTypeShaderCircle:
            return @"ShaderCircle";
        case TMMNativeDrawingTypeImage:
            return @"Image";
        case TMMNativeDrawingTypeShaderImage:
            return @"ShaderImage";
        case TMMNativeDrawingTypeImageRect:
            return @"ImageRect";
        case TMMNativeDrawingTypeImageData:
            return @"ImageData";
        case TMMNativeDrawingTypeDrawLayer:
            return @"DrawLayer";
        case TMMNativeDrawingTypeOval:
            return @"Oval";
        case TMMNativeDrawingTypeShaderOval:
            return @"ShaderOval";
        case TMMNativeDrawingTypeArc:
            return @"Arc";
        case TMMNativeDrawingTypeShaderArc:
            return @"ShaderArc";
        default:
            return @"None";
    }
}
