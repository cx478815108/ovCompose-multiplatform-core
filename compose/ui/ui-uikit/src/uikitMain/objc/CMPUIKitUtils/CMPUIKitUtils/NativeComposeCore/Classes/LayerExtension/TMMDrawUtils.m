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

#import "TMMDrawUtils.h"
#import "TMMComposeTextLayer.h"
#import "TMMComposeNativePaint.h"
#import "TMMComposeNativePath.h"
#import "TMMNativeRoundRect.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMComposeAdaptivedCanvasViewV2.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMNativeBasicShader.h"
#import "TMMComposeNativeColorFilter.h"

inline float TMMComposeCoreDeviceDensity(void) {
    static float density = 0;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        density = [UIScreen mainScreen].scale;
    });
    return density;
}

inline UIColor *TMMComposeCoreMakeUIColorFromULong(uint64_t colorValue) {
    return [UIColor colorWithRed:((colorValue >> 48) & 0xff) / 255.0f
                           green:((colorValue >> 40) & 0xff) / 255.0f
                            blue:((colorValue >> 32) & 0xff) / 255.0f
                           alpha:((colorValue >> 56) & 0xff) / 255.0f];
}

inline uint64_t TMMNativeDataHashFromPaint(TMMComposeNativePaint *paint) {
    CGFloat shaderHash = 0;
    if([paint.shader isKindOfClass:TMMNativeBasicShader.class]) {
        shaderHash = [paint.shader propertyHash];
    }
    
    CGFloat colorFilterHash = 0;
    if ([paint.colorFilter isKindOfClass:[TMMComposeNativeColorFilter class]]) {
        colorFilterHash = [paint.colorFilter hash];
    }

    const float floats[11] = {
        [paint alpha],
        [paint strokeWidth],
        [paint strokeMiterLimit],
        (float)[paint isAntiAlias],
        (float)[paint blendMode],
        (float)[paint style],
        (float)[paint strokeCap],
        (float)[paint strokeJoin],
        (float)[paint filterQuality],
        (float)shaderHash,
        (float)colorFilterHash
    };
    uint64_t hash = TMMFNVHash(floats, sizeof(floats));
    hash ^= [paint colorValue];
    hash *= 1099511628211ULL;
    return hash;
}

// 64-bit FNV-1a hash algorithm
inline uint64_t TMMFNVHash(const void *data, size_t len) {
    uint64_t hash = 14695981039346656037ULL;
    const unsigned char *bytes = data;
    for (size_t i = 0; i < len; ++i) {
        hash ^= (uint64_t)bytes[i];
        hash *= 1099511628211ULL;
    }
    return hash;
}

inline uint64_t TMMFNVHashFloatArray(NSArray<NSNumber *> *array) {
    uint64_t hash = 14695981039346656037ULL;
    for (NSNumber *number in array) {
        hash ^= (uint64_t)[number unsignedLongLongValue];
        hash *= 1099511628211ULL;
    }
    return hash;
}

inline uint64_t TMMComposeCoreHash4Floats(float a, float b, float c, float d) {
    // Combine the floats into an array
    const float floats[4] = {a, b, c, d};
    // Compute the hash
    return TMMFNVHash(floats, sizeof(floats));
}

inline uint64_t TMMComposeCoreHash6Floats(float a, float b, float c, float d, float e, float f) {
    // Combine the floats into an array
    const float floats[6] = {a, b, c, d, e, f};
    // Compute the hash
    return TMMFNVHash(floats, sizeof(floats));
}

inline uint64_t TMMComposeCoreHash8Floats(float a, float b, float c, float d, float e, float f,float g, float h) {
    // Combine the floats into an array
    const float floats[8] = {a, b, c, d, e, f, g, h};
    // Compute the hash
    return TMMFNVHash(floats, sizeof(floats));
}

inline uint64_t TMMComposeCoreHash3UInt64(uint64_t a, uint64_t b, uint64_t c) {
    // Combine the floats into an array
    const uint64_t array[3] = {a, b, c};
    // Compute the hash
    return TMMFNVHash(array, sizeof(array));
}

inline uint64_t TMMComposeCoreHashNSArray(NSArray *array) {
    CGFloat floats[array.count];
    for (int i = 0; i < array.count; ++i) {
        floats[i] = ((NSObject *)array[i]).hash;
    }
    return TMMFNVHash(floats, sizeof(floats));
}

id _Nullable TMMComposeCoreNativeNullableAnyCast(id _Nullable object) {
    return object;
}

id TMMComposeCoreNativeAnyCast(id object) {
    return object;
}

TMMComposeNativePath *TMMComposeCoreNativeCreateNativePath(void) {
    return [[TMMComposeNativePath alloc] init];
}

TMMNativeRoundRect *TMMComposeCoreNativeCreateDefaultRoundRect(void) {
    return [[TMMNativeRoundRect alloc] init];
}

TMMComposeAdaptivedCanvasView *TMMComposeAdaptivedCanvasViewCreate(void) {
    return [[TMMComposeAdaptivedCanvasView alloc] init];
}

TMMComposeTextLayer *TMMComposeTextCreate(void) {
    return [[TMMComposeTextLayer alloc] init];
}

UIImage *UIImageFromBitmapParams(void *data,
                                 NSUInteger dataLength,
                                 size_t width,
                                 size_t height,
                                 size_t byteSize,
                                 size_t bytesPerPixel,
                                 size_t bitsPerComponent,
                                 size_t rowBytes,
                                 CGBitmapInfo bitmapInfo) {
    NSData *dataObject = [NSData dataWithBytes:data length:dataLength];
    CFDataRef cfData = (__bridge CFDataRef)dataObject;
    CGDataProviderRef dataRef = CGDataProviderCreateWithCFData(cfData);
    static CGColorSpaceRef colorSpace;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        colorSpace = CGColorSpaceCreateDeviceRGB();
    });
    CGImageRef imageRef = CGImageCreate(width,
                                        height,
                                        bitsPerComponent,
                                        bytesPerPixel,
                                        rowBytes,
                                        colorSpace,
                                        bitmapInfo,
                                        dataRef,
                                        NULL,
                                        false,
                                        kCGRenderingIntentDefault);
    UIImage *image = [UIImage imageWithCGImage:imageRef];
    CGImageRelease(imageRef);
    CGDataProviderRelease(dataRef);
    return image;
}

UIImage *TMMDecodedImageFromPath(NSString *imagePath) {

    NSURL *resourcesURL = [NSURL fileURLWithPath:[NSBundle.mainBundle.resourcePath stringByAppendingPathComponent:@"compose-resources"]];
    NSString *absoluteImagePath = [resourcesURL URLByAppendingPathComponent:imagePath].path;
    UIImage *originalImage = [UIImage imageWithContentsOfFile:absoluteImagePath];
    if (!originalImage) {
        // 如果图像加载失败，返回 nil
        NSLog(@"originalImage null, path=%@", absoluteImagePath);
        return nil;
    }

    CGImageRef cgImage = originalImage.CGImage;
    CGColorSpaceRef colorSpace = CGColorSpaceCreateDeviceRGB();
    CGContextRef context = CGBitmapContextCreate(NULL,
                                                 originalImage.size.width,
                                                 originalImage.size.height,
                                                 CGImageGetBitsPerComponent(cgImage),
                                                 CGImageGetBytesPerRow(cgImage),
                                                 CGImageGetColorSpace(cgImage),
                                                 CGImageGetBitmapInfo(cgImage));

    CGContextDrawImage(context,
                       CGRectMake(0.0, 0.0, originalImage.size.width, originalImage.size.height),
                       cgImage);
    CGImageRef decodedImage = CGBitmapContextCreateImage(context);

    CGContextRelease(context);
    CGColorSpaceRelease(colorSpace);

    return [UIImage imageWithCGImage:decodedImage];
}

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"

// #define EnableNativeLogToKotlin

/**
 * Kotlin中println与NSLog时序不正确，都统一到kotlin。
 * TODO: 未来统一到NSLog可能是一个更好的选择
 */
void TMMNativeLogToKotlin(NSString *format, ...) {
#ifdef EnableNativeLogToKotlin
    va_list args;
    va_start(args, format);
    NSString *logMessage = [[NSString alloc] initWithFormat:format arguments:args];
    va_end(args);
    Class cls = NSClassFromString(@"SharedTranslateKt");
    [cls performSelector:NSSelectorFromString(@"objcKotlinLogContent:") withObject:logMessage];
#endif
}

#pragma clang diagnostic pop
