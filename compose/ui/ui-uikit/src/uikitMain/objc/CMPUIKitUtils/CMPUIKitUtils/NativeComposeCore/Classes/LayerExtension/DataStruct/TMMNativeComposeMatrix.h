//
//  TMMNativeComposeMatrix.h
//  NativeComposeCore
//
//  Created by krauschen on 2024/7/19.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 4 x 4 矩阵对应 androidx.compose.ui.graphics.Matrix
/// 该矩阵初始化就和 androidx.compose.ui.graphics.Matrix 保持一致，均为单位矩阵
@interface TMMNativeComposeMatrix : NSObject

/// 内部的 CATransform3D
@property (nonatomic, assign, readonly) CATransform3D transform3D;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

/// 创建一个 matrix 对象
+ (instancetype)matrix;

/// 单独设置矩阵列某一列的值
/// - Parameters:
///   - column: 列数
///   - a: 浮点数
///   - b: 浮点数
///   - c: 浮点数
///   - d: 浮点数
- (void)setColumn:(int)column a:(float)a b:(float)b c:(float)c d:(float)d;

/// 单独设置矩阵列某一行的值
/// - Parameters:
///   - row: 行数
///   - a: 浮点数
///   - b: 浮点数
///   - c: 浮点数
///   - d: 浮点数
- (void)setRow:(int)row a:(float)a b:(float)b c:(float)c d:(float)d;

#pragma mark - 矩阵变换操作

- (void)concat:(TMMNativeComposeMatrix *)matrix;

/// 进行偏移 x、y、z
- (void)translate:(float)x y:(float)y z:(float)z;

/// 多 x、y、z 进行缩放
- (void)scale:(float)x y:(float)y z:(float)z;

/// 旋转 X 轴，单位是角度，不是弧度
- (void)rotateX:(float)degrees;

/// 旋转 Y 轴，单位是角度，不是弧度
- (void)rotateY:(float)degrees;

/// 旋转 Z 轴，单位是角度，不是弧度
- (void)rotateZ:(float)degrees;

/// 矩阵翻转
- (void)invert;

@end

NS_ASSUME_NONNULL_END
