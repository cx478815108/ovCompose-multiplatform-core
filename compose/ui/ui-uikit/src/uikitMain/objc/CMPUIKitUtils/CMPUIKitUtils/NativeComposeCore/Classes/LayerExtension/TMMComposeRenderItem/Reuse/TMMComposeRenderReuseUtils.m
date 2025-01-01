//
//  UIView+TMMComposeRenderReuseUtils.m
//  CMPUIKitUtils
//
//  Created by krauschen on 2024/12/25.
//

#import "TMMComposeRenderReuseUtils.h"
#import "TMMCanvasViewProxy.h"
#import "TMMRenderReuseCache.h"

#pragma mark - TMMCanvasViewProxy 私有接口声明
@interface TMMCanvasViewProxy()
- (void)prepareForReuse;
- (void)enterReusePool;
@end

/// 所有 Compose 场景都可以从全局的缓存池中复用 TMMCanvasViewProxy
static TMMRenderReuseCache <TMMCanvasViewProxy *> *globalReusePool(void) {
    static TMMRenderReuseCache *cache;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        cache = [TMMRenderReuseCache cacheWithObjectLimitCount:50];
    });
    return cache;
}

///  将 TMMRenderReuseCache 的 ptr 指针转换成 TMMRenderReuseCache 对象
/// - Parameter reusePoolPtr: TMMRenderReuseCache 的 ptr 指针
NS_INLINE TMMRenderReuseCache *TMMRenderReuseCacheFromPtr(intptr_t reusePoolPtr) {
    return (__bridge TMMRenderReuseCache *)(CFTypeRef)reusePoolPtr;
}

#pragma mark - public
intptr_t TMMNativeCreateComposeSceneReusePool(void) {
    TMMRenderReuseCache *cache = [TMMRenderReuseCache cacheWithObjectLimitCount:100];
    CFTypeRef cacheRef = (__bridge_retained CFTypeRef)cache;
    return (intptr_t)cacheRef;
}

void TMMNativeReleaseComposeSceneReusePool(intptr_t reusePoolPtr) {
    TMMRenderReuseCache *sceneCache = (__bridge TMMRenderReuseCache *)(CFTypeRef)reusePoolPtr;
    [globalReusePool() addObjectFromReuseCache:sceneCache];
    CFTypeRef cacheRef = (CFTypeRef)reusePoolPtr;
    CFRelease(cacheRef);
}

TMMCanvasViewProxy * _Nonnull TMMCanvasViewProxyDequeFromReusePool(intptr_t reusePoolPtr) {
    TMMRenderReuseCache<TMMCanvasViewProxy *> *cache = TMMRenderReuseCacheFromPtr(reusePoolPtr);
    TMMCanvasViewProxy *proxy = [cache dequeueObject];
    if (proxy) {
        [proxy prepareForReuse];
    } else {
        proxy = [globalReusePool() dequeueObject];
        if (!proxy) {
            proxy = [[TMMCanvasViewProxy alloc] init];
        }
    }
    return proxy;
}

FOUNDATION_EXTERN void TMMCanvasViewProxyEnqueToReusePool(TMMCanvasViewProxy * _Nonnull proxy, intptr_t reusePoolPtr) {
    TMMRenderReuseCache<TMMCanvasViewProxy *> *cache = TMMRenderReuseCacheFromPtr(reusePoolPtr);
    BOOL enqueResult = [cache enqueObject:proxy];
    if (!enqueResult) {
        enqueResult = [globalReusePool() enqueObject:proxy];
    }
    if (enqueResult) {
        [proxy enterReusePool];
    }
}
