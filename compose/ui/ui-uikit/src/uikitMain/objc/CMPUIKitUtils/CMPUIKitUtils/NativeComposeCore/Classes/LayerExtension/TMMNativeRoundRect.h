//
//  TMMNativeRoundRect.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/3.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// 该类主要是包装了一些圆角参数，将会被直接应用到 Kotlin 侧
@interface TMMNativeRoundRect : NSObject

/// The offset of the left edge of this rectangle from the x axis
@property (nonatomic, assign) float left;

/// The offset of the top edge of this rectangle from the y axis
@property (nonatomic, assign) float top;

/// The offset of the right edge of this rectangle from the x axis
@property (nonatomic, assign) float right;

/// The offset of the bottom edge of this rectangle from the y axis
@property (nonatomic, assign) float bottom;

@property (nonatomic, assign) float topLeftCornerRadiusX;
@property (nonatomic, assign) float topLeftCornerRadiusY;

@property (nonatomic, assign) float topRightCornerRadiusX;
@property (nonatomic, assign) float topRightCornerRadiusY;

@property (nonatomic, assign) float bottomRightCornerRadiusX;
@property (nonatomic, assign) float bottomRightCornerRadiusY;

@property (nonatomic, assign) float bottomLeftCornerRadiusX;
@property (nonatomic, assign) float bottomLeftCornerRadiusY;

- (BOOL)containsWithPointX:(float)pointX pointY:(float)pointY;

/// 获取一个对所有字段取 hash 的值，如果一个对象上的字段的值一直，则获取的 datahash 一致
- (NSUInteger)dataHash;

@end

NS_ASSUME_NONNULL_END
