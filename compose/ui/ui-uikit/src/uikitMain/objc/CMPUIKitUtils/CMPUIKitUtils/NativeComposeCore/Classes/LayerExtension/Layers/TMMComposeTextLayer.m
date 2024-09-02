
#import "TMMComposeTextLayer.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMNativeComposeAdaptivedCanvas.h"
#import "TMMDrawUtils.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMComposeTextStyle.h"
#import <UIKit/UIKit.h>

@class TMMComposeAdaptivedCanvasView;
@class TMMNativeComposeAdaptivedCanvas;
@class TMMComposeAdaptivedCanvasLayer;

@implementation TMMComposeTextLayer : CALayer

- (instancetype)init {
    self = [super init];
    if (self) {
        // 添加LayoutManager
        _layoutManager = [[NSLayoutManager alloc] init];
        _textContainer = [[NSTextContainer alloc] init];
        // IOS默认前面会空5px的间距，去掉对齐Compose
        _textContainer.lineFragmentPadding = 0.0;
        [_layoutManager addTextContainer:_textContainer];
    }
    return self;
}

- (CGPoint)measureAndLayoutText:(NSString *)string
                       maxWidth:(float)maxWidth
                      maxHeight:(float)maxHeight
                          style:(TMMComposeTextStyle *)style {
    CGFloat density = TMMComposeCoreDeviceDensity();
    self.contentsScale = density;
    // 保存文本
    NSDictionary *attributes = @{
        NSFontAttributeName: [style createUIFont],
        NSParagraphStyleAttributeName: [style createParagraphStyle],
        NSKernAttributeName: @([style letterSpace])
    };
    _storage = [[NSTextStorage alloc] initWithString:string attributes:attributes];
    [_storage addLayoutManager:_layoutManager];
    [self wrapTextContainer:maxWidth/density maxHeight:maxHeight/density textStyle:style];
    // 测量文本高度
    _range = [_layoutManager glyphRangeForTextContainer:_textContainer];
    CGRect boundingRect = [_layoutManager boundingRectForGlyphRange:_range inTextContainer:_textContainer];
    CGFloat width = CGRectGetWidth(boundingRect);
    CGFloat height = CGRectGetHeight(boundingRect);
    // 设置Layer的宽高
    self.frame = boundingRect;
    return CGPointMake(width, height);
}

- (void)wrapTextContainer:(float) maxWidth
                maxHeight:(float) maxHeight
                 textStyle:(TMMComposeTextStyle*) style{
    // 添加Text的约束
    CGSize containerSize = CGSizeMake(maxWidth, maxHeight);
    _textContainer.size = containerSize;
    _textContainer.maximumNumberOfLines = style.maxLines;
}

- (void)paint:(TMMComposeAdaptivedCanvasView *)view
        color:(uint64_t)color {
    // 更新颜色
    UIColor *uiColor = TMMComposeCoreMakeUIColorFromULong(color);
    [_storage addAttribute:NSForegroundColorAttributeName value:uiColor range:NSMakeRange(0, _storage.length)];
    [self setNeedsDisplay];
}

/// 获取第一行文本的baseline
- (CGFloat)getFirstBaseline {
    return [self getBaselineByIndex:0] * TMMComposeCoreDeviceDensity();
}

/// 获取最后一行文本的baseline
- (CGFloat)getLastBaseline {
    NSUInteger numberOfGlyphs = [self.layoutManager numberOfGlyphs];
    return [self getBaselineByIndex:numberOfGlyphs - 1] * TMMComposeCoreDeviceDensity();
}

/// 获取index对应行的baseline
- (CGFloat)getBaselineByIndex:(NSInteger)index {
    NSUInteger numberOfGlyphs = [self.layoutManager numberOfGlyphs];
    if (numberOfGlyphs <= 0 || index < 0) {
        return 0.0;
    }
    // 获取当前字形的行片段
    NSRange lineGlyphRange;
    CGRect lineFragmentRect = [self.layoutManager lineFragmentRectForGlyphAtIndex:index effectiveRange:&lineGlyphRange];
    // 获取当前字形的基线偏移
    CGFloat baselineOffset = [self.layoutManager locationForGlyphAtIndex:index].y;
    // 计算基线位置
    return lineFragmentRect.origin.y + baselineOffset;
}

- (void)drawInContext:(CGContextRef)ctx {
    UIGraphicsPushContext(ctx);
    [self.layoutManager drawGlyphsForGlyphRange:_range atPoint:CGPointZero];
    UIGraphicsPopContext();
}
@end
