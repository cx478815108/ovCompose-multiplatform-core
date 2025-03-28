//
//  TMMCALayerSaveState.m
//  UIKitCanvas
//
//  Created by 陈雄 on 2025/2/27.
//

#import "TMMCALayerSaveState.h"

CALayerSaveState CALayerSaveStateCreateSafeGuard(void) {
    CALayerSaveState state;
    memset(&state, 0, sizeof(state));
    state.transform = CATransform3DIdentity;
    state.makeType = CALayerSaveStateMakeTypeSafeGuard;
    return state;
}

NSString *TMMNSStringFromCATransform3D(CATransform3D transform) {
    return [NSString stringWithFormat:
            @"["
            @"\n  [%.2f, %.2f, %.2f, %.2f],"
            @"\n  [%.2f, %.2f, %.2f, %.2f],"
            @"\n  [%.2f, %.2f, %.2f, %.2f],"
            @"\n  [%.2f, %.2f, %.2f, %.2f]"
            @"\n]",
            transform.m11, transform.m12, transform.m13, transform.m14,
            transform.m21, transform.m22, transform.m23, transform.m24,
            transform.m31, transform.m32, transform.m33, transform.m34,
            transform.m41, transform.m42, transform.m43, transform.m44];
}
