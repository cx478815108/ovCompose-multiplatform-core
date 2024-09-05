//
//  TMMComposeSpanStyle.h
//  CMPUIKitUtils
//
//  Created by iverwang on 2024/9/2.
//

#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"

#ifndef TMMComposeTextSpanAttributes_h
#define TMMComposeTextSpanAttributes_h

@interface TMMComposeTextSpanAttributes : NSObject
@property (nonatomic, assign) int start;
@property (nonatomic, assign) int end;
@property (nonatomic, assign) int fontSize;
@property (nonatomic, assign) UIFontWeight fontWeight;
@property (nonatomic, assign) float letterSpace;
@property (nonatomic, nullable, copy) NSString *fontFamily;
@property (nonatomic, assign) uint64_t foregroundColor;
@property (nonatomic, assign) uint64_t backgroundColor;
@property (nonatomic, assign) TMMNativeItalicType italicType;
@property (nonatomic, assign) TMMNativeTextDecorator textDecorator;

- (instancetype _Nonnull)initWithStart:(int)start
                                    end:(int)end
                               fontSize:(int)fontSize
                             fontWeight:(UIFontWeight)fontWeight
                            letterSpace:(float)letterSpace
                             fontFamily:(NSString *_Nullable)fontFamily
                        foregroundColor:(uint64_t)foregroundColor
                        backgroundColor:(uint64_t)backgroundColor
                             italicType:(TMMNativeItalicType)italicType
                          textDecorator:(TMMNativeTextDecorator)textDecorator;

- (void)processSpanTextAttributes:(NSMutableAttributedString *_Nonnull)string
                           uiFont:(UIFont*_Nonnull)uiFont
                           italic:(TMMNativeItalicType)parentItalic;

- (void)processSpanTextColor:(NSTextStorage *_Nonnull)storage;

@end


#endif /* TMMComposeTextSpanAttributes_h */
