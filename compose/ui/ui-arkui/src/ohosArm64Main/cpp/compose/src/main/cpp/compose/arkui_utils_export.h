#ifndef ANDROIDX_COMPOSE_UI_ARKUI_UTILS_EXPORT_H
#define ANDROIDX_COMPOSE_UI_ARKUI_UTILS_EXPORT_H

#include <stdbool.h>
#include "napi/native_api.h"

#ifdef __cplusplus
#define EXTERN_C_START extern "C" {
#define EXTERN_C_END }
#else
#define EXTERN_C_START
#define EXTERN_C_END
#endif

EXTERN_C_START
void androidx_compose_ui_arkui_utils_init(napi_env env, napi_value exports);
napi_value androidx_compose_ui_arkui_utils_wrapped(napi_env env, void *nativeController);
EXTERN_C_END

#endif