//
//  TMMNativeRoundRect.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/3.
//

#import "TMMNativeRoundRect.h"
#import "TMMDrawUtils.h"

@implementation TMMNativeRoundRect

- (NSUInteger)dataHash {
    const float floats[12] = {
        _left,
        _top,
        _right,
        _bottom,
        _topLeftCornerRadiusX,
        _topLeftCornerRadiusY,
        _topRightCornerRadiusX,
        _topRightCornerRadiusY,
        _bottomRightCornerRadiusX,
        _bottomRightCornerRadiusY,
        _bottomLeftCornerRadiusX,
        _bottomLeftCornerRadiusY,
    };
    return TMMFNVHash(floats, sizeof(floats));
}

- (BOOL)containsWithPointX:(float)pointX pointY:(float)pointY {
    return NO;
}

- (NSString *)description {
    return [NSString stringWithFormat:@"<RoundRect:%p left:%f right:%f top:%f bottom:%f ...>", self, self.left, self.right, self.top, self.bottom];
}

@end
