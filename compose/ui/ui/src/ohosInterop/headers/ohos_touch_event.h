//
// Created by krauschen on 2024/3/26.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#ifndef OHOSTOUCHEVENT_H
#define OHOSTOUCHEVENT_H

#include "js_native_api.h"

typedef napi_value OhosJSTouchEvent;
typedef napi_value OhosJSTouchObject;

#pragma mark - v2
/* 单个触摸事件点位对象 */
typedef struct OhosNativeTouchObject {
    int touchType;
    long id;
    float x;
    float y;
} OhosNativeTouchObject;

/* 单个触摸事件历史点位对象 */
typedef struct OhosNativeTouchHistoricalPoint {
    int size;
    float force;
    long timestamp;
    OhosNativeTouchObject *touchObject;
} OhosNativeTouchHistoricalPoint;

/* 单个触摸事件历史点位对象 */
typedef struct OhosNativeTouchEvent {
    long id;
    int touchType;
    long timeStamp; // 对齐到 Android Compose

    int touchesCount;
    void *touchesObject;

    int changedTouchesCount;
    void *changeTouchesObject;

    int historicalPointsCount;
    void *historicalPoints;

} OhosNativeTouchEvent;

/*
根据 JS 的 touchEvent 创建一个 C 的 TouchEvent
*/
extern OhosNativeTouchEvent *
ohos_create_native_touch_event_from_jsevent(OhosJSTouchEvent jsTouchEvent);

/*
获取 nativeTouchEvent 数组中的 touchObject
*/
extern OhosNativeTouchObject *
ohos_native_touch_get_touch_object_at_index(OhosNativeTouchEvent *nativeEvent, int index);

/*
获取 nativeTouchEvent 数组中的 changedTouchObject
*/
extern OhosNativeTouchObject *
ohos_native_touch_get_changed_touch_object_at_index(OhosNativeTouchEvent *nativeEvent, int index);

/*
获取 nativeTouchEvent 数组中的 historicalPoint
*/
extern OhosNativeTouchHistoricalPoint *
ohos_native_touch_get_historycal_point_at_index(OhosNativeTouchEvent *nativeEvent, int index);

/*
释放 nativeTouchEvent
*/
extern void ohos_delete_native_touch_event(OhosNativeTouchEvent *nativeEvent);

#endif // OHOSTOUCHEVENT_H
