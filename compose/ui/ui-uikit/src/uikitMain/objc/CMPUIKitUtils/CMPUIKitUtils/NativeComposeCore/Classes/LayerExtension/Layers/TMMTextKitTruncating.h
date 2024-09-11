//
//  TMMTextKitTruncating.h
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2024/9/4.
//

#import <Foundation/Foundation.h>

@class TMMTextKitContext;
NS_ASSUME_NONNULL_BEGIN

@protocol TMMTextKitTruncating <NSObject>

@property (nonatomic, assign, readonly) NSArray* visibleRanges;
@property (nonatomic, assign, readonly) CGRect truncationStringRect;

/**
 A truncater object is initialized with the full state of the text.  It is a Single Responsibility Object that is
 mutative.  It configures the state of the TextKit components (layout manager, text container, text storage) to achieve
 the intended truncation, then it stores the resulting state for later fetching.

 The truncater may mutate the state of the text storage such that only the drawn string is actually present in the
 text storage itself.

 The truncater should not store a strong reference to the context to prevent retain cycles.
 */
- (instancetype)initWithContext:(TMMTextKitContext *)context
     truncationAttributedString:(NSAttributedString *)truncationAttributedString
         avoidTailTruncationSet:(NSCharacterSet *)avoidTailTruncationSet
                constrainedSize:(CGSize)constrainedSize;

@end

NS_ASSUME_NONNULL_END
