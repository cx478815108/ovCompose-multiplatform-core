#ifndef ANDROIDX_COMPOSE_UI_ARKUI_UTILS_XCOMPONENT_LOG_H
#define ANDROIDX_COMPOSE_UI_ARKUI_UTILS_XCOMPONENT_LOG_H

#ifdef DEBUG

#include <hilog/log.h>

#define LOGD(fmt, ...) OH_LOG_Print(LOG_APP, LOG_DEBUG, 1000, "compose_arkui", fmt, ##__VA_ARGS__)
#define LOGI(fmt, ...) OH_LOG_Print(LOG_APP, LOG_INFO, 1000, "compose-arkui", fmt, ##__VA_ARGS__)
#define LOGE(fmt, ...) OH_LOG_Print(LOG_APP, LOG_ERROR, 1000, "compose-arkui", fmt, ##__VA_ARGS__)

#else

#define LOGD(fmt, ...)
#define LOGI(fmt, ...)
#define LOGE(fmt, ...)

#endif

#endif // ANDROIDX_COMPOSE_UI_ARKUI_UTILS_XCOMPONENT_LOG_H
