//
//  UIView+TMMDispatchEvent.m
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2025/4/1.
//  Copyright © 2025 Tencent Inc. All rights reserved.
//

#import "UIView+TMMDispatchEvent.h"

@implementation UIView(TMMDispatchEvent)

- (BOOL)tmm_consumeComposeEvent:(UIEvent *)event {
    NSSet *touches = [event allTouches];
    UITouch *touch = [touches anyObject];
    if (touch) {
        CGPoint touchPoint = [touch locationInView:self];

        NSLog(@"shouldConsumeComposeEvent touchPoint %ld", (long) touch.phase);
        if (CGRectContainsPoint(self.bounds, touchPoint)) {
            UIView *target = [self hitTest:touchPoint withEvent:event];
            if (!target) {
                return NO;
            }
            if (touch.phase == UITouchPhaseBegan) {
                [target touchesBegan:touches withEvent:event];
                for (UIGestureRecognizer *gesture in target.gestureRecognizers) {
                    [gesture touchesBegan:touches withEvent:event];
                }
                
            } else if (touch.phase == UITouchPhaseMoved) {
                [target touchesMoved:touches withEvent:event];
                for (UIGestureRecognizer *gesture in target.gestureRecognizers) {
                    [gesture touchesMoved:touches withEvent:event];
                }
            } else if (touch.phase == UITouchPhaseEnded) {
                [target touchesEnded:touches withEvent:event];
                for (UIGestureRecognizer *gesture in target.gestureRecognizers) {
                    [gesture touchesEnded:touches withEvent:event];
                }
                
                if ([target isKindOfClass:UIControl.class]) {
                    [((UIControl *)target) sendActionsForControlEvents:UIControlEventTouchUpInside];
                }
            } else if (touch.phase == UITouchPhaseCancelled) {
                [target touchesCancelled:touches withEvent:event];
                for (UIGestureRecognizer *gesture in target.gestureRecognizers) {
                    [gesture touchesCancelled:touches withEvent:event];
                }
            }

            return YES;
        }
    }
    return YES;
}
@end
