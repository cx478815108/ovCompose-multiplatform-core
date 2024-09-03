
#import "TMMComposeTextLayer.h"
#import "TMMComposeAdaptivedCanvasView.h"
#import "TMMNativeComposeAdaptivedCanvas.h"
#import "TMMDrawUtils.h"
#import "TMMComposeAdaptivedCanvasLayer.h"
#import "TMMComposeTextAttributes.h"
#import "TMMTextKitRender.h"
#import "TMMComposeMemoryCache.h"
#import <UIKit/UIKit.h>

TMMComposeMemoryCache *sharedTMMTextKitRendererCache(void)
{
    static TMMComposeMemoryCache *memeoryCache;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        memeoryCache = [[TMMComposeMemoryCache alloc] init];
        memeoryCache.name = @"__TMMTextKitRendererCache";
        memeoryCache.countLimit = 500;
        memeoryCache.costLimit = 6 * 1024 * 1025;
    });
    
    return memeoryCache;
}

static NSNumber *tmmCreateTextCacheKey(TMMComposeTextAttributes *attributes, CGSize constraintSize) {
    NSArray *hashArray = @[@(attributes.fontSize),
                           @(attributes.align),
                           @(attributes.fontWeight),
                           @(attributes.lineHeight),
                           @(attributes.letterSpace),
                           @(attributes.maxLines),
                           @(attributes.backgroundColor),
                           @(attributes.lineBreakMode),
                           @(attributes.fontFamily.hash),
                           @(attributes.content.hash),
                           @(constraintSize.width),
                           @(constraintSize.height),
    ];
    return @(TMMFNVHashFloatArray(hashArray));
}

TMMTextKitRender *rendererForAttributes(TMMComposeTextAttributes *attributes, const CGSize constrainedSize)
{
    CGSize cacheSize = CGSizeMake(roundf(constrainedSize.width), roundf(constrainedSize.height));
    
    TMMComposeMemoryCache *cache = sharedTMMTextKitRendererCache();

    NSNumber *hashCode = tmmCreateTextCacheKey(attributes, cacheSize);
    
    TMMTextKitRender *renderer = [cache objectForKey:hashCode];
    
    if (!renderer) {
        renderer = [[TMMTextKitRender alloc] initWithTextKitAttributes:attributes 
                                                       constrainedSize:constrainedSize
                                                          textHashCode:hashCode];
        [cache setObject:renderer forKey:hashCode];
    }
    return renderer;
}

static void renderCacheWithKey(TMMTextKitRender *render, TMMComposeTextAttributes *attributes, const CGSize constrainedSize) {
    CGSize cacheSize = CGSizeMake(roundf(constrainedSize.width), roundf(constrainedSize.height));
    TMMComposeMemoryCache *cache = sharedTMMTextKitRendererCache();
    NSNumber *hashCode = tmmCreateTextCacheKey(attributes, cacheSize);
    [cache setObject:render forKey:hashCode];
}

@interface TMMComposeTextLayer()
@property (nonatomic, strong) UIColor *bgColor;
@property (nonatomic, strong) TMMTextKitRender *textRender;
@end

@implementation TMMComposeTextLayer : CALayer

- (CGPoint)measureAndLayout:(TMMComposeTextAttributes *)attributes
                   maxWidth:(float)maxWidth
                  maxHeight:(float)maxHeight {
    CGFloat density = TMMComposeCoreDeviceDensity();
    self.contentsScale = density;
    
    if (attributes.backgroundColor != 0) {
        _bgColor = TMMComposeCoreMakeUIColorFromULong(attributes.backgroundColor);
    }
    
    _textRender = rendererForAttributes(attributes, CGSizeMake(maxWidth / density, maxHeight / density));
    CGSize size = [_textRender size];
    // 设置Layer的宽高
    self.frame = CGRectMake(0, 0, size.width, size.height);
    return CGPointMake(size.width, size.height);
}

- (void)paint:(TMMComposeAdaptivedCanvasView *)view
        color:(uint64_t)color {
    UIColor *foregroundColor = TMMComposeCoreMakeUIColorFromULong(color);
    [_textRender updateTextAttribute:NSForegroundColorAttributeName value:foregroundColor];
    [self setNeedsDisplay];
}

/// 获取第一行文本的baseline
- (CGFloat)getFirstBaseline {
    return [self getBaselineByIndex:0] * TMMComposeCoreDeviceDensity();
}

/// 获取最后一行文本的baseline
- (CGFloat)getLastBaseline {
    NSUInteger numberOfGlyphs = [_textRender numberOfGlyphs];
    return [self getBaselineByIndex:numberOfGlyphs - 1] * TMMComposeCoreDeviceDensity();
}

/// 获取index对应行的baseline
- (CGFloat)getBaselineByIndex:(NSInteger)index {
    return [_textRender getBaselineByIndex:index];
}

- (void)drawInContext:(CGContextRef)ctx {
    CGRect boundsRect = CGContextGetClipBoundingBox(ctx);
    if(_bgColor) {
        CGContextSetFillColorWithColor(ctx, _bgColor.CGColor);
        CGContextFillRect(ctx, boundsRect);
    }
    [_textRender drawInContext:ctx bounds:boundsRect];
}
@end
