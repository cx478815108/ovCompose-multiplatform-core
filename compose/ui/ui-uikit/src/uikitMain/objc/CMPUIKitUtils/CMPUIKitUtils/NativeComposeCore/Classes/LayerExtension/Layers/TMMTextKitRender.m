//
//  TMMTextKitRender.m
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2024/9/2.
//

#import "TMMTextKitRender.h"
#import "TMMTextKitContext.h"
#import "TMMComposeTextAttributes.h"
#import "TMMComposeMemoryCache.h"
#import "TMMDrawUtils.h"
#import "TMMTextKitShadower.h"
#import "TMMTextKitTailTruncater.h"

static NSCharacterSet *_defaultAvoidTruncationCharacterSet(void)
{
    static NSCharacterSet *truncationCharacterSet;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        NSMutableCharacterSet *mutableCharacterSet = [[NSMutableCharacterSet alloc] init];
        [mutableCharacterSet formUnionWithCharacterSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
        [mutableCharacterSet addCharactersInString:@".,!?:;"];
        truncationCharacterSet = mutableCharacterSet;
    });
    return truncationCharacterSet;
}

@implementation TMMTextKitRender {
    CGSize _calculatedSize;
}

#pragma mark - Initialization

- (instancetype)initWithTextKitAttributes:(TMMComposeTextAttributes *)textAttributes
                          constrainedSize:(const CGSize)constrainedSize
                             textHashCode:(NSNumber *)textHashCode
{
    if (self = [super init]) {
        _constrainedSize = constrainedSize;
        _textHashCode = textHashCode;
        
        _shadower = [[TMMTextKitShadower alloc] initWithShadowOffset:textAttributes.shadowOffset
                                                         shadowColor:textAttributes.finalShadowColor
                                                       shadowOpacity:textAttributes.shadowOpacity
                                                        shadowRadius:textAttributes.shadowRadius];
        
        // We must inset the constrained size by the size of the shadower.
        CGSize shadowConstrainedSize = [_shadower insetSizeWithConstrainedSize:_constrainedSize];
        
        _context = [[TMMTextKitContext alloc] initWithAttributedString:textAttributes.attributeString
                                                         lineBreakMode:textAttributes.lineBreakMode
                                                  maximumNumberOfLines:textAttributes.maxLines
                                                       constrainedSize:constrainedSize];
        
        _truncater = [[TMMTextKitTailTruncater alloc] initWithContext:_context
                                           truncationAttributedString:textAttributes.truncationAttributedString
                                               avoidTailTruncationSet:_defaultAvoidTruncationCharacterSet()
                                                      constrainedSize:shadowConstrainedSize];
        
        _textAttributes = textAttributes;
        [self _calculateSize];
    }
    return self;
}

#pragma mark - Sizing

- (void)_calculateSize
{
    // Force glyph generation and layout, which may not have happened yet (and isn't triggered by
    // -usedRectForTextContainer:).
    [_context performBlockWithLockedTextKitComponents:^(NSLayoutManager *layoutManager, NSTextStorage *textStorage, NSTextContainer *textContainer) {
        [layoutManager ensureLayoutForTextContainer:textContainer];
    }];
    
    
    CGRect constrainedRect = {CGPointZero, _constrainedSize};
    __block CGRect boundingRect;
    [_context performBlockWithLockedTextKitComponents:^(NSLayoutManager *layoutManager, NSTextStorage *textStorage, NSTextContainer *textContainer) {
        NSRange range = [layoutManager glyphRangeForTextContainer:textContainer];
        boundingRect = [layoutManager boundingRectForGlyphRange:range inTextContainer:textContainer];
    }];
    boundingRect = CGRectIntersection(boundingRect, constrainedRect);
    _calculatedSize = boundingRect.size;
}

- (CGSize)size
{
    return _calculatedSize;
}

#pragma mark - Drawing

- (void)drawInContext:(CGContextRef)context bounds:(CGRect)bounds
{
    // We add an assertion so we can track the rare conditions where a graphics context is not present
    NSAssert(context, @"This is no good without a context.");
    
    CGRect shadowInsetBounds = [_shadower insetRectWithConstrainedRect:bounds];
    
    CGContextSaveGState(context);
    //  [_shadower setShadowInContext:context];
    UIGraphicsPushContext(context);
    
    [_context performBlockWithLockedTextKitComponents:^(NSLayoutManager *layoutManager, NSTextStorage *textStorage, NSTextContainer *textContainer) {
        NSRange glyphRange = [layoutManager glyphRangeForBoundingRect:bounds inTextContainer:textContainer];
        [layoutManager drawBackgroundForGlyphRange:glyphRange atPoint:shadowInsetBounds.origin];
        [layoutManager drawGlyphsForGlyphRange:glyphRange atPoint:shadowInsetBounds.origin];
    }];
    
    UIGraphicsPopContext();
    CGContextRestoreGState(context);
}

- (void)updateTextAttribute:(NSString *)key value:(id)value {
    NSArray<TMMComposeTextSpanAttributes*> *spanStyles = self->_textAttributes.spanStyles;
    [_context performBlockWithLockedTextKitComponents:^(NSLayoutManager *layoutManager, NSTextStorage *textStorage, NSTextContainer *textContainer) {
        [textStorage addAttribute:key value:value range:NSMakeRange(0, textStorage.length)];
        // 更新富文本颜色，必须要在整体颜色之后覆盖，否则不生效
        for (TMMComposeTextSpanAttributes *spanStyle in spanStyles) {
            if (spanStyle != nil) {
                [spanStyle processSpanTextColor:textStorage];
            }
        }
    }];
}

- (NSUInteger)numberOfGlyphs {
    __block NSUInteger numberOfGlyphs = 0;
    [_context performBlockWithLockedTextKitComponents:^(NSLayoutManager *layoutManager, NSTextStorage *textStorage, NSTextContainer *textContainer) {
        numberOfGlyphs = [layoutManager numberOfGlyphs];
    }];
    
    return numberOfGlyphs;
}

- (CGFloat)getBaselineByIndex:(NSInteger)index {
    __block CGFloat baseLine = 0.0f;
    if (index < 0) {
        return baseLine;
    }
    [_context performBlockWithLockedTextKitComponents:^(NSLayoutManager *layoutManager, NSTextStorage *textStorage, NSTextContainer *textContainer) {
        NSUInteger numberOfGlyphs = [layoutManager numberOfGlyphs];
        NSRange lineGlyphRange;
        // 获取当前字形的行片段
        CGRect lineFragmentRect = [layoutManager lineFragmentRectForGlyphAtIndex:index effectiveRange:&lineGlyphRange];
        // 获取当前字形的基线偏移
        CGFloat baselineOffset = [layoutManager locationForGlyphAtIndex:index].y;
        baseLine = lineFragmentRect.origin.y + baselineOffset;
    }];
    return baseLine;
}

- (NSUInteger)lineCount
{
    __block NSUInteger lineCount = 0;
    [_context performBlockWithLockedTextKitComponents:^(NSLayoutManager *layoutManager, NSTextStorage *textStorage, NSTextContainer *textContainer) {
        NSUInteger numberOfGlyphs = [layoutManager numberOfGlyphs];
        for (NSRange lineRange = { 0, 0 }; NSMaxRange(lineRange) < numberOfGlyphs;) {
            CGRect lineRect = [layoutManager lineFragmentRectForGlyphAtIndex:NSMaxRange(lineRange) effectiveRange:&lineRange];
            if (CGRectIsEmpty(lineRect)) {
                break;
            }
            lineCount++;
        }
    }];
    
    return lineCount;
}

//- (std::vector<NSRange>)visibleRanges
//{
//  return _truncater.visibleRanges;
//}

@end
