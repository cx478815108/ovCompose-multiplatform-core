
#import <UIKit/UIKit.h>
#import "TMMComposeTextStyle.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeAdaptivedCanvasView;

@protocol ITMMComposeText <NSObject>

/// 测量文本宽高，并且为TMMComposeText设置Frame
- (CGPoint)measureAndLayoutText:(NSString *)string
                       maxWidth:(float)maxWidth
                      maxHeight:(float)maxHeight
                          style:(TMMComposeTextStyle *)style;

/// 将文本绘制到TMMComposeText上
- (void)paint:(TMMComposeAdaptivedCanvasView *)view
        color:(uint64_t)color;

/// 获取第一行文本的baseline
- (CGFloat)getFirstBaseline;

/// 获取最后一行文本的baseline
- (CGFloat)getLastBaseline;

@end


@interface TMMComposeTextLayer : CALayer <ITMMComposeText>

@property (nonatomic, strong) NSTextStorage *storage;
@property (nonatomic, strong) NSLayoutManager *layoutManager;
@property (nonatomic, strong) NSTextContainer *textContainer;
@property (nonatomic, assign) NSRange range;

@end

NS_ASSUME_NONNULL_END
