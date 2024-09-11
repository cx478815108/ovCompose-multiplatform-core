#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import "TMMComposeTextSpanAttributes.h"
#import "TMMNativeEnums.h"

NS_ASSUME_NONNULL_BEGIN

/// 保存Compose的TextStyle以及其他属性
@interface TMMComposeTextAttributes : NSObject

@property (nonatomic, assign) int fontSize;
@property (nonatomic, assign) NSTextAlignment align;
@property (nonatomic, assign) UIFontWeight fontWeight;
@property (nonatomic, assign) float lineHeight;
@property (nonatomic, assign) float letterSpace;
@property (nonatomic, assign) int maxLines;
@property (nonatomic, assign) uint64_t foregroundColor;
@property (nonatomic, assign) uint64_t backgroundColor;
@property (nonatomic, assign) NSLineBreakMode lineBreakMode;

@property (nonatomic, assign) CGSize shadowOffset;
@property (nonatomic, assign) uint64_t shadowColor;
@property (nonatomic, assign) CGFloat shadowOpacity;
@property (nonatomic, assign) CGFloat shadowRadius;

@property (nonatomic, copy) NSString *content;
@property (nonatomic, assign) TMMNativeItalicType italicType;
@property (nonatomic, assign) TMMNativeTextDecorator textDecorator;
@property (nonatomic, nullable, copy) NSString *fontFamily;
@property (nonatomic, nullable, strong) NSArray<TMMComposeTextSpanAttributes*> *spanStyles;

/// 根据TMMComposeTextAttributes的属性创建UIFont对象
- (UIFont *)createUIFont;
/// 根据TMMComposeTextAttributes的属性创建ParagraphStyle对象
- (NSMutableParagraphStyle *)createParagraphStyle;

- (NSAttributedString *)attributeString;

- (UIColor *)finalShadowColor;
- (NSAttributedString *)truncationAttributedString;
@end

NS_ASSUME_NONNULL_END
