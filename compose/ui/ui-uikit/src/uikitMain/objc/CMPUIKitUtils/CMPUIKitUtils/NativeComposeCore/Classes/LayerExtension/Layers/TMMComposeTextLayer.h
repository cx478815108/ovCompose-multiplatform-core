
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeAdaptivedCanvasView;

@protocol ITMMComposeText <NSObject>

/// 测量文本宽高，并且为TMMComposeText设置Frame
- (CGPoint)measureAndLayoutText:(NSString*) string
           maxWidth:(float) maxWidth
          maxHeight:(float) maxHeight
           fontSize:(int) fontSize;

/// 将文本绘制到TMMComposeText上
- (void)paint:(TMMComposeAdaptivedCanvasView*) view
        color:(uint64_t) color;

@end


@interface TMMComposeTextLayer : CALayer <ITMMComposeText>

@property (nonatomic, strong) NSTextStorage* storage;
@property (nonatomic, strong) NSLayoutManager* layoutManager;
@property (nonatomic, strong) NSTextContainer* textContainer;
@property (nonatomic, assign) NSRange range;

@end
NS_ASSUME_NONNULL_END
