#import <UIKit/UIKit.h>
#import "TMMComposeTextAttributes.h"
#import "TMMDrawUtils.h"
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// 保存Compose的TextStyle以及其他属性
@implementation TMMComposeTextAttributes : NSObject
/// 根据TMMComposeTextStyle的属性创建UIFont对象
- (UIFont *_Nonnull)createUIFont {
    UIFont *result = [self createUIFontWithFamily];
    // 处理斜体
    if (_italicType == TMMNativeItalicSpecific) {
        CGAffineTransform matrix = TEXT_MATRIX_ITALIC;
        UIFontDescriptor *desc = [result.fontDescriptor fontDescriptorWithMatrix:matrix];
        return [UIFont fontWithDescriptor:desc size:_fontSize];
    }
    return result;
}

/// 根据FontFamily创建UIFont对象
- (UIFont *_Nonnull)createUIFontWithFamily {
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

/// 根据TMMComposeTextAttributes的属性创建ParagraphStyle对象
- (NSMutableParagraphStyle *)createParagraphStyle {
    NSMutableParagraphStyle *style = [[NSMutableParagraphStyle alloc] init];
    style.alignment = _align;
    if (_lineHeight != NAN) {
        style.maximumLineHeight = _lineHeight;
        style.minimumLineHeight = _lineHeight;
    }
    return style;
}

- (NSAttributedString *)attributeString {
    UIFont *uiFont = [self createUIFont];
    NSMutableDictionary *attributes = @{
        NSFontAttributeName: uiFont,
        NSParagraphStyleAttributeName: [self createParagraphStyle],
        NSKernAttributeName: @([self letterSpace]),
        NSUnderlineStyleAttributeName: (_textDecorator == TMMNativeTextDecoratorUnderLine) ? @(NSUnderlineStyleSingle): @(NSUnderlineStyleNone),
        NSStrikethroughStyleAttributeName: (_textDecorator == TMMNativeTextDecoratorLineThrough) ? @(NSUnderlineStyleSingle): @(NSUnderlineStyleNone),
    }.mutableCopy;
    
    NSMutableAttributedString *attributedString =  [[NSMutableAttributedString alloc] initWithString:_content attributes:attributes];
    // 使用spanStyles中的属性覆盖掉部分属性，实现富文本
    for (TMMComposeTextSpanAttributes *spanStyle in _spanStyles) {
        if (spanStyle != nil) {
            [spanStyle processSpanTextAttributes:attributedString uiFont:uiFont italic:_italicType];
        }
    }
    return attributedString;
}

- (UIColor *)finalShadowColor {
    return TMMComposeCoreMakeUIColorFromULong(_shadowColor);
}

- (NSAttributedString *)truncationAttributedString {
    return [[NSAttributedString alloc] initWithString:@"..."];
}

@end

NS_ASSUME_NONNULL_END
