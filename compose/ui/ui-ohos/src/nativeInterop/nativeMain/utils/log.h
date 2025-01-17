//
// Created on 2023/12/18.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#ifndef NAPI_COMMON_LOG_H
#define NAPI_COMMON_LOG_H

// #ifdef DEBUG

#include <hilog/log.h>

#define LOGD(fmt, ...) OH_LOG_Print(LOG_APP, LOG_DEBUG, 1000, "compose-skia", fmt, ##__VA_ARGS__)
#define LOGI(fmt, ...) OH_LOG_Print(LOG_APP, LOG_INFO, 1000, "compose-skia", fmt, ##__VA_ARGS__)
#define LOGE(fmt, ...) OH_LOG_Print(LOG_APP, LOG_ERROR, 1000, "compose-skia", fmt, ##__VA_ARGS__)

// #else
//
// #define LOGD(fmt, ...) 
// #define LOGI(fmt, ...) 
// #define LOGE(fmt, ...) 
//
// #endif

#endif //NAPI_COMMON_LOG_H
