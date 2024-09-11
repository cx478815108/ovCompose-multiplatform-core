//
//  TMMTextKitRender.h
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2024/9/2.
//

#import <UIKit/UIKit.h>
@class TMMComposeTextAttributes;
@class TMMTextKitContext;
@class TMMTextKitShadower;
@class TMMComposeMemoryCache;
@protocol TMMTextKitTruncating;

NS_ASSUME_NONNULL_BEGIN

@interface TMMTextKitRender : NSObject
/**
 Designated Initializer
 @discussion Sizing will occur as a result of initialization, so be careful when/where you use this.
 */
- (instancetype)initWithTextKitAttributes:(const TMMComposeTextAttributes *)textStyle
                          constrainedSize:(const CGSize)constrainedSize
                             textHashCode:(NSNumber *)textHashCode;

@property (nonatomic, strong, readonly) TMMTextKitContext *context;

@property (nonatomic, strong, readonly) id<TMMTextKitTruncating> truncater;
//
@property (nonatomic, strong, readonly) TMMTextKitShadower *shadower;

@property (nonatomic, assign, readonly) CGSize constrainedSize;

@property (nonatomic, strong, readonly) NSNumber *textHashCode;

@property (nonatomic, nonnull, readonly) TMMComposeTextAttributes* textAttributes;

#pragma mark - Drawing
/*
 Draw the renderer's text content into the bounds provided.

 @param bounds The rect in which to draw the contents of the renderer.
 */
- (void)drawInContext:(CGContextRef)context bounds:(CGRect)bounds;

- (void)updateTextAttribute:(NSString *)key value:(id)value;

#pragma mark - Layout

/*
 Returns the computed size of the renderer given the constrained size and other parameters in the initializer.
 */
- (CGSize)size;

#pragma mark - Text Ranges

/*
 The character range from the original attributedString that is displayed by the renderer given the parameters in the
 initializer.
 */
//- (std::vector<NSRange>)visibleRanges;

/*
 The number of lines shown in the string.
 */
- (NSUInteger)lineCount;

- (NSUInteger)numberOfGlyphs;

- (CGFloat)getBaselineByIndex:(NSInteger)index;

@end

NS_ASSUME_NONNULL_END
