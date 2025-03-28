//
//  TMMAsyncTaskLayer.m
//  CMPUIKitUtils
//
//  Created by krauschen on 2025/1/7.
//

#import "TMMAsyncTaskLayer.h"
#import "TMMDrawUtils.h"

NS_INLINE dispatch_queue_t TextAsyncPaintQueue(void) {
    static dispatch_queue_t queue = NULL;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        queue = dispatch_queue_create("com.tencent.qqlive.cmp.native.compose.text.paint.queue", DISPATCH_QUEUE_SERIAL);
        dispatch_set_target_queue(queue, dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_HIGH, 0));
    });
    return queue;
}

@implementation TMMAsyncTaskLayer

- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)commitAsyncTask:(TMMNativeOneResultBlock)asyncTask density:(float)density {
    self.contentsGravity = kCAGravityTop;
    self.contentsScale = density;
    dispatch_async(TextAsyncPaintQueue(), ^{
        intptr_t imageAddress = asyncTask();
        CFTypeRef imageRef = (CFTypeRef)imageAddress;
        UIImage *image = (__bridge UIImage *)imageRef;
        dispatch_async(dispatch_get_main_queue(), ^{
            if (image) {
                self.contents = (__bridge id)image.CGImage;
                CFRelease(imageRef);
            } else {
                self.contents = nil;
            }
        });
    });
}

- (NSDictionary *)lookin_customDebugInfos {
    return @{
            @"title": @"Text",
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
