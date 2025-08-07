//
//  TMMComposeTabService.h
//  CMPUIKitUtils
//
//  Created by ginsengguan on 2025/8/6.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@protocol TMMComposeInjectCommonService <NSObject>

// tab开关相关
- (BOOL)tmm_getTabToggleIsOnKey:(nonnull NSString *)key defaultValue:(BOOL)defaultValue;

- (BOOL)tmm_getTabToggleIsOnKey:(nonnull NSString *)key defaultValue:(BOOL)defaultValue needReport:(BOOL)needReport;

- (NSDictionary<NSString *,id> * __nullable)tmm_getTabMapValueKey:(NSString *)key;

- (int32_t)tmm_getConfigGrayPolicyIdKey:(NSString *)key needReport:(BOOL)needReport;

- (int32_t)tmm_getToggleGrayPolicyIdKey:(NSString *)key needReport:(BOOL)needReport;

// log相关
- (void)tmm_logMessage:(NSString*)tag message:(NSString *)message;
@end

@interface TMMComposeInjectCommonServiceImpl : NSObject<TMMComposeInjectCommonService>
+ (instancetype)sharedInstance;

- (void)injectCommonService:(id<TMMComposeInjectCommonService>)commonService;

@end

NS_ASSUME_NONNULL_END
