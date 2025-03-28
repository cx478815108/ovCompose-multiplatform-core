//
//  CALayer+PictureRecorder.m
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/26.
//

#import "CALayer+PictureRecorder.h"
#import <objc/runtime.h>

@implementation CALayer (TMMPictureRecorder)

- (NSInteger)tmmComposeHostingLayerHash {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (void)setTmmComposeHostingLayerHash:(NSInteger)tmmComposeHostingLayerHash {
    objc_setAssociatedObject(self, @selector(tmmComposeHostingLayerHash), @(tmmComposeHostingLayerHash), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

@end
