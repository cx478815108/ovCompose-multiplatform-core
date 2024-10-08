//
//  InteropWrapView.m
//  CMPUIKitUtils
//
//  Created by 闫文静 on 2024/8/28.
//

#import "TMMInteropWrapView.h"

NSInteger const gTMMInteractionViewTag = 1008611;

@interface InteropWarpPanGestureRecognizer : UIPanGestureRecognizer

@property (nonatomic, strong) UIView *responderView;
@property (nonatomic, strong) UIView *interActionView;

- (instancetype)initWithResponder:(UIView *)responderView;

@end

@implementation InteropWarpPanGestureRecognizer

- (instancetype)initWithResponder:(UIView *)responderView
{
    self = [super init];
    if (self) {
        self.responderView = responderView;
    }
    return self;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesBegan:touches withEvent:event];
    if ([touches.anyObject valueForKey:@"responder"] == nil) {
        [self.interActionView touchesBegan:touches withEvent:event];
    }
  
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesMoved:touches withEvent:event];
    if ([touches.anyObject valueForKey:@"responder"] == nil) {
        [self.interActionView touchesMoved:touches withEvent:event];
    }
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesEnded:touches withEvent:event];
    
    if ([touches.anyObject valueForKey:@"responder"] == nil) {
        [self.interActionView touchesEnded:touches withEvent:event];
    }
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesCancelled:touches withEvent:event];
    
    if ([touches.anyObject valueForKey:@"responder"] == nil) {
        [self.interActionView touchesCancelled:touches withEvent:event];
    }
}

- (UIView *)interActionView {
    if (!_interActionView) {
        UIView *targetView = _responderView;
        NSInteger viewTag = targetView.tag;
        while (viewTag != gTMMInteractionViewTag && targetView) {
            targetView = targetView.superview;
            viewTag = targetView.tag;
        }
        _interActionView = targetView;
    }
    return _interActionView;
}

@end


@implementation TMMInteropWrapView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.showsVerticalScrollIndicator = NO;
        self.showsHorizontalScrollIndicator = NO;
        [self addGestureRecognizer:[[InteropWarpPanGestureRecognizer alloc] initWithResponder:self]];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.contentSize = CGSizeMake(self.bounds.size.width + 1, self.bounds.size.height + 1);
        [self addGestureRecognizer:[[InteropWarpPanGestureRecognizer alloc] initWithResponder:self]];
    }
    return self;
}

- (void)setBounds:(CGRect)bounds {
    [super setBounds:bounds];
    self.contentSize = CGSizeMake(self.bounds.size.width + 1, self.bounds.size.height + 1);
}

- (void)setFrame:(CGRect)frame {
    [super setFrame:frame];
    self.contentSize = CGSizeMake(self.bounds.size.width + 1, self.bounds.size.height + 1);
}

@end
