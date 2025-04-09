#ifndef ANDROIDX_COMPOSE_UI_ARKUI_UTILS_EXPORT_H
#define ANDROIDX_COMPOSE_UI_ARKUI_UTILS_EXPORT_H

#include "napi/native_api.h"
#include "xcomponent_common.h"

EXTERN_C_START
void androidx_compose_ui_arkui_utils_init(napi_env env, napi_value exports);
napi_value androidx_compose_ui_arkui_utils_wrapped(napi_env env, void *nativeController);

Boolean androidx_compose_ui_arkui_utils_xcomponent_prepareDraw(void *render);
Boolean androidx_compose_ui_arkui_utils_xcomponent_finishDraw(void *render);
void androidx_compose_ui_arkui_utils_xcomponent_registerFrameCallback(void *render);
void androidx_compose_ui_arkui_utils_xcomponent_unregisterFrameCallback(void *render);
EXTERN_C_END

#endif