//
//  TMMImageTinitContentLayer.m
//  CMPUIKitUtils
//
//  Created by 陈雄 on 2025/3/18.
//

#import "TMMFastTintColorImageContentLayer.h"
#import "TMMNativeBaseLayer.h"

@interface TMMFastTintColorImageContentLayer()
@property (nonatomic, strong) TMMCANoAnimationLayer *contentsLayer;
@end

@implementation TMMFastTintColorImageContentLayer

/// 重写去除 CALayer 的隐式动画 性能最好
- (id<CAAction>)actionForKey:(NSString *)event {
    return nil;
}

- (void)layoutSublayers {
    [super layoutSublayers];
    if (_contentsLayer) {
        if (!CGRectEqualToRect(_contentsLayer.frame, self.bounds)) {
            _contentsLayer.frame = self.bounds;
        }
    }
}

#pragma mark - public
- (void)clearContents {
    if (self.contents) {
        self.contents = nil;
    }
    if (self.mask) {
        self.mask = nil;
    }
    if (_contentsLayer) {
        [_contentsLayer removeFromSuperlayer];
    }
    self.backgroundColor = [UIColor clearColor].CGColor;
}

- (void)setImage:(CGImageRef)image tintColor:(nullable UIColor *)tintColor {
    if (!image) {
        [self clearContents];
        return;
    }
    
    if (!tintColor) {
        self.contents = (__bridge id _Nullable)(image);
        _contentsLayer.contents = nil;
        if (_contentsLayer.sublayers) {
            [_contentsLayer removeFromSuperlayer];
        }
        self.backgroundColor = [UIColor clearColor].CGColor;
    } else {
        CALayer *contentsLayer = self.contentsLayer;
        contentsLayer.contents = (__bridge id _Nullable)(image);
        contentsLayer.frame = self.bounds;
        if (self.mask != contentsLayer) {
            self.mask = contentsLayer;
        }
        if (self.backgroundColor != [tintColor CGColor]) {
            self.backgroundColor = [tintColor CGColor];
        }
    }
}

#pragma mark - getter
- (TMMCANoAnimationLayer *)contentsLayer {
    if (_contentsLayer) {
        return _contentsLayer;
    }
    _contentsLayer = [TMMCANoAnimationLayer layer];
    return _contentsLayer;
}

@end
