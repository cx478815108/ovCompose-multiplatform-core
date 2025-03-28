//
//  TMMImageDisplayLayer.h
//  CMPUIKitUtils
//
//  Created by 陈雄 on 2025/3/17.
//

#import <UIKit/UIKit.h>
#import "TMMFastTintColorImageContentLayer.h"

NS_ASSUME_NONNULL_BEGIN

@class TMMComposeNativeColorFilter;
@class TMMGaussianBlurFilter;
@class TMMComposeNativePaint;

@interface TMMImageDisplayLayer : TMMFastTintColorImageContentLayer

#ifdef DEBUG
@property (nonatomic, strong) UIColor *tintColor;
#endif

- (void)setImage:(CGImageRef)imagePointer
       srcOffset:(CGPoint)srcOffset
         srcSize:(CGSize)srcSize
       dstOffset:(CGPoint)dstOffset
         dstSize:(CGSize)dstSize
     colorFilter:(TMMComposeNativeColorFilter *)colorFilter
      blurFilter:(TMMGaussianBlurFilter *)blurFilter
           paint:(TMMComposeNativePaint *)paint
         density:(CGFloat)density;

@end

NS_ASSUME_NONNULL_END
