#ifndef ANDROIDX_COMPOSE_UI_ARKUI_XCOMPONENTRENDER_C_H
#define ANDROIDX_COMPOSE_UI_ARKUI_XCOMPONENTRENDER_C_H

#include <stdbool.h>

#ifdef __cplusplus
#define EXTERN_C_START extern "C" {
#define EXTERN_C_END }
#else
#define EXTERN_C_START
#define EXTERN_C_END
#endif

EXTERN_C_START
bool androidx_compose_ui_arkui_utils_xcomponent_c_prepareDraw(void *render);
bool androidx_compose_ui_arkui_utils_xcomponent_c_finishDraw(void *render);
// extern "C" void androidx_compose_ui_arkui_xcomponent_c_registerFrameCallback(void *render);
// extern "C" void androidx_compose_ui_arkui_xcomponent_c_unregisterFrameCallback(void *render);
EXTERN_C_END

#endif