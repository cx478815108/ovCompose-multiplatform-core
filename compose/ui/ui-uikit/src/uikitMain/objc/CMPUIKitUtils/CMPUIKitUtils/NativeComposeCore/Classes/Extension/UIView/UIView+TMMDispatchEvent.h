//
//  UIView+TMMDispatchEvent.h
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2025/4/1.
//  Copyright © 2025 Tencent Inc. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIView(TMMDispatchEvent)

- (BOOL)tmm_consumeComposeEvent:(UIEvent *)event;

@end

NS_ASSUME_NONNULL_END
