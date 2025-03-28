//
//  TMMNativeInteractiveLayer.h
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2025/3/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/*
 此类的作用是给Compose的节点增加native视图，在点击compose节点时，通过iOS的hitTest找到此视图，然后转发调用compose的事件处理流程
 */
@interface TMMNativeInteractiveView : UIView

@end

NS_ASSUME_NONNULL_END
