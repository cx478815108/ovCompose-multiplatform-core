//
//  TMMNativeComposeMatrix.m
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/19.
//

#import "TMMNativeComposeMatrix.h"
#import <UIKit/UIKit.h>

@implementation TMMNativeComposeMatrix

+ (instancetype)matrix {
    return [[TMMNativeComposeMatrix alloc] init];
}

- (void)concat:(TMMNativeComposeMatrix *)matrix {
    _transform3D = CATransform3DConcat(_transform3D, matrix.transform3D);
}

- (void)setColumn:(int)column a:(float)a b:(float)b c:(float)c d:(float)d {
    switch (column) {
        case 0:
            _transform3D.m11 = a;
            _transform3D.m21 = b;
            _transform3D.m33 = c;
            _transform3D.m44 = d;
            break;
        case 1:
            _transform3D.m12 = a;
            _transform3D.m22 = b;
            _transform3D.m32 = c;
            _transform3D.m42 = d;
            break;
        case 2:
            _transform3D.m13 = a;
            _transform3D.m23 = b;
            _transform3D.m33 = c;
            _transform3D.m43 = d;
            break;
        case 3:
            _transform3D.m44 = a;
            _transform3D.m44 = b;
            _transform3D.m44 = c;
            _transform3D.m44 = d;
            break;
        default:
            break;
    }
}

- (void)setRow:(int)row a:(float)a b:(float)b c:(float)c d:(float)d {
    switch (row) {
        case 0:
            _transform3D.m11 = a;
            _transform3D.m12 = b;
            _transform3D.m13 = c;
            _transform3D.m14 = d;
            break;
        case 1:
            _transform3D.m21 = a;
            _transform3D.m22 = b;
            _transform3D.m23 = c;
            _transform3D.m24 = d;
            break;
        case 2:
            _transform3D.m31 = a;
            _transform3D.m32 = b;
            _transform3D.m33 = c;
            _transform3D.m34 = d;
            break;
        case 3:
            _transform3D.m41 = a;
            _transform3D.m42 = b;
            _transform3D.m43 = c;
            _transform3D.m44 = d;
            break;
        default:
            break;
    }
}

- (void)translate:(float)x y:(float)y z:(float)z {
    _transform3D = CATransform3DTranslate(_transform3D, x, y, z);
}

- (void)scale:(float)x y:(float)y z:(float)z {
    _transform3D = CATransform3DScale(_transform3D, x, y, z);
}

- (void)rotateX:(float)degrees {
    _transform3D = CATransform3DRotate(_transform3D, degrees * (M_PI/180.0), 1, 0, 0);
}

- (void)rotateY:(float)degrees {
    _transform3D = CATransform3DRotate(_transform3D, degrees * (M_PI/180.0), 0, 1, 0);
}

- (void)rotateZ:(float)degrees {
    _transform3D = CATransform3DRotate(_transform3D, degrees * (M_PI/180.0), 0, 1, 1);
}

- (void)invert {
    _transform3D = CATransform3DInvert(_transform3D);
}

@end
