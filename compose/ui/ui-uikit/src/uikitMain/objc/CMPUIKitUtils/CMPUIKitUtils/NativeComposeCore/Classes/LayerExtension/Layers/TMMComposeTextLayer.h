
#import <UIKit/UIKit.h>
#import "TMMComposeTextAttributes.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeAdaptivedCanvasView;

@protocol ITMMComposeText <NSObject>

/// 测量文本宽高，并且为TMMComposeText设置Frame
- (CGPoint)measureAndLayout:(TMMComposeTextAttributes *)attributes
                   maxWidth:(float)maxWidth
                  maxHeight:(float)maxHeight;

/// 将文本绘制到TMMComposeText上
- (void)paint:(TMMComposeAdaptivedCanvasView *)view
        color:(uint64_t)color;

/// 获取第一行文本的baseline
- (CGFloat)getFirstBaseline;

/// 获取最后一行文本的baseline
- (CGFloat)getLastBaseline;

@end


@interface TMMComposeTextLayer : CALayer <ITMMComposeText>

@end

NS_ASSUME_NONNULL_END
