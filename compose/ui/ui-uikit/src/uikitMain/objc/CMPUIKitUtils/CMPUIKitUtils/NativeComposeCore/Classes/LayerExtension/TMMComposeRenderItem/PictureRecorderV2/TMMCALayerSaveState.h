//
//  TMMCALayerSaveState.h
//  UIKitCanvas
//
//  Created by 陈雄 on 2025/2/27.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, CALayerSaveStateMakeType) {
    CALayerSaveStateMakeTypeSafeGuard, // 安全守卫
    CALayerSaveStateMakeTypeSave, // 纯 save 操作
    CALayerSaveStateMakeTypeClip, // clip 产生的
};

typedef struct CALayerSaveState {
    CATransform3D transform;
    CGFloat translateX;
    CGFloat translateY;
    int clipCount;
    CALayerSaveStateMakeType makeType;// 该次 save 产生的类型
} CALayerSaveState;

FOUNDATION_EXTERN OS_ALWAYS_INLINE CALayerSaveState CALayerSaveStateCreateSafeGuard(void);

FOUNDATION_EXTERN NSString *TMMNSStringFromCATransform3D(CATransform3D transForm);

NS_ASSUME_NONNULL_END
