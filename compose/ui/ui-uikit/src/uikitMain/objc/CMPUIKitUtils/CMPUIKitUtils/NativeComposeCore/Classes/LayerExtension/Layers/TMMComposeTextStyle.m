#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import "TMMComposeTextStyle.h"

NS_ASSUME_NONNULL_BEGIN

/// 保存Compose的TextStyle以及其他属性
@implementation TMMComposeTextStyle : NSObject

/// 根据TMMComposeTextStyle的属性创建UIFont对象
- (UIFont *)createUIFont {
    if (_fontFamily == nil || _fontFamily.length == 0) {
        return [UIFont systemFontOfSize:(_fontSize) weight:_fontWeight];
    }
    UIFontDescriptor *fontDesc = [UIFontDescriptor fontDescriptorWithFontAttributes:@{
            UIFontDescriptorFamilyAttribute: _fontFamily,
            UIFontDescriptorTraitsAttribute: @{UIFontWeightTrait: @(_fontWeight)}
    }];
    UIFont *font = [UIFont fontWithDescriptor:fontDesc size:_fontSize];
    if (font) {
        return font;
    }
    NSString *fontName = [UIFont fontNamesForFamilyName:_fontFamily].firstObject;
    if (fontName) {
        UIFontDescriptor *fontDesc = [UIFontDescriptor fontDescriptorWithFontAttributes:@{
                UIFontDescriptorFamilyAttribute: fontName,
                UIFontDescriptorTraitsAttribute: @{UIFontWeightTrait: @(_fontWeight)}
        }];
        font = [UIFont fontWithDescriptor:fontDesc size:_fontSize];
    } else {
        if (@available(iOS 13.0, *)) {
            if ([_fontFamily.lowercaseString containsString:@"monospace"]) {
                font = [UIFont monospacedSystemFontOfSize:_fontSize weight:_fontWeight];
            } else {
                font = [UIFont systemFontOfSize:(_fontSize) weight:_fontWeight];
            }
        } else {
            font = [UIFont systemFontOfSize:(_fontSize) weight:_fontWeight];
        }
    }
    return font;
}

/// 根据TMMComposeTextStyle的属性创建ParagraphStyle对象
- (NSMutableParagraphStyle *)createParagraphStyle {
    NSMutableParagraphStyle *style = [[NSMutableParagraphStyle alloc] init];
    style.alignment = _align;
    if (_lineHeight != NAN) {
        style.maximumLineHeight = _lineHeight;
        style.minimumLineHeight = _lineHeight;
    }
    return style;
}

@end

NS_ASSUME_NONNULL_END
