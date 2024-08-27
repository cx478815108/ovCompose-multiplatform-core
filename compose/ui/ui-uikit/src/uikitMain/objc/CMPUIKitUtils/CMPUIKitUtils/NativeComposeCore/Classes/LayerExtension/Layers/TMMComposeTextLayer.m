
#import "TMMComposeTextLayer.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMNativeComposeAdaptivedCanvas.h"
#import "TMMDrawUtils.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import <UIKit/UIKit.h>

@class TMMComposeAdaptivedCanvasView;
@class TMMNativeComposeAdaptivedCanvas;
@class TMMComposeAdaptivedCanvasLayer;

@implementation TMMComposeTextLayer:CALayer

- (instancetype)init
{
    self = [super init];
    if (self) {
        // 添加LayoutManager
        _layoutManager = [[NSLayoutManager alloc] init];
        _textContainer =[[NSTextContainer alloc] init];
        // IOS默认前面会空5px的间距，去掉对齐Compose
        _textContainer.lineFragmentPadding = 0.0;
        [_layoutManager addTextContainer:_textContainer];
    }
    return self;
}

- (CGPoint)measureAndLayoutText:(NSString*) string
           maxWidth:(float) maxWidth
          maxHeight:(float) maxHeight
           fontSize:(int) fontSize {
    CGFloat density = TMMComposeCoreDeviceDensity();
    self.contentsScale = density;
    // 保存文本
    NSDictionary *attributes = @{
        NSFontAttributeName: [UIFont systemFontOfSize:(fontSize)]
    };
    _storage = [[NSTextStorage alloc] initWithString:string attributes:attributes];
    [_storage addLayoutManager:_layoutManager];
    // 添加Text的约束
    CGSize containerSize = CGSizeMake((maxWidth) / density, maxHeight / density);
    _textContainer.size = containerSize;
    // 测量文本高度
    _range = [_layoutManager glyphRangeForTextContainer:_textContainer];
    CGRect boundingRect = [_layoutManager boundingRectForGlyphRange:_range inTextContainer:_textContainer];
    CGFloat width = CGRectGetWidth(boundingRect);
    CGFloat height = CGRectGetHeight(boundingRect);
    // 设置Layer的宽高
    self.frame = boundingRect;
    return CGPointMake(width, height);
}

- (void)paint:(TMMComposeAdaptivedCanvasView *)view
        color:(uint64_t)color {
    // 更新颜色
    UIColor *uiColor = TMMComposeCoreMakeUIColorFromULong(color);
    [_storage addAttribute:NSForegroundColorAttributeName value:uiColor range:NSMakeRange(0, _storage.length)];
    [self setNeedsDisplay];
}

- (void)drawInContext:(CGContextRef)ctx {
    UIGraphicsPushContext(ctx);
    [self.layoutManager drawGlyphsForGlyphRange:_range atPoint:CGPointZero];
    UIGraphicsPopContext();
}
@end
