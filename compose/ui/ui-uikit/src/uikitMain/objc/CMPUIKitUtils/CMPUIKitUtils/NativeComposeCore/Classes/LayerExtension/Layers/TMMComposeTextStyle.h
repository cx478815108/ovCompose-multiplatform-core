#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// 保存Compose的TextStyle以及其他属性
@interface TMMComposeTextStyle : NSObject

@property (nonatomic, assign) int fontSize;
@property (nonatomic, assign) NSTextAlignment align;
@property (nonatomic, assign) UIFontWeight fontWeight;
@property (nonatomic, assign) float lineHeight;
@property (nonatomic, assign) float letterSpace;
@property (nonatomic, assign) int maxLines;
@property (nonatomic, nullable, strong) NSString *fontFamily;

/// 根据TMMComposeTextStyle的属性创建UIFont对象
- (UIFont *)createUIFont;

/// 根据TMMComposeTextStyle的属性创建ParagraphStyle对象
- (NSMutableParagraphStyle *)createParagraphStyle;

@end

NS_ASSUME_NONNULL_END
