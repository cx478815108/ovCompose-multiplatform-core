#ifndef ANDROIDX_COMPOSE_UI_ARKUI_XCOMPONENTRENDER_C_H
#define ANDROIDX_COMPOSE_UI_ARKUI_XCOMPONENTRENDER_C_H

#include "compose/xcomponent_render.h"
#include "utils/log.h"

extern "C" bool androidx_compose_ui_arkui_xcomponent_c_prepareDraw(void *render) {
    LOGI("androidx_compose_ui_arkui_xcomponent_c_prepareDraw render(%{public}p)", render);
    auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::XComponentRender *>(render);
    return xComponentRender->EglPrepareDraw();
}

extern "C" bool androidx_compose_ui_arkui_xcomponent_c_finishDraw(void *render) {
    LOGI("androidx_compose_ui_arkui_xcomponent_c_finishDraw render(%{public}p)", render);
    auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::XComponentRender *>(render);
    return xComponentRender->EglFinishDraw();
}

// extern "C" void androidx_compose_ui_arkui_xcomponent_c_registerFrameCallback(void *render) {
//     LOGI("androidx_compose_ui_arkui_xcomponent_c_registerFrameCallback render(%{public}p)", render);
//     auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::XComponentRender *>(render);
//     xComponentRender->RegisterFrameCallback();
// }
//
// extern "C" void androidx_compose_ui_arkui_xcomponent_c_unregisterFrameCallback(void *render) {
//     LOGI("androidx_compose_ui_arkui_xcomponent_c_unregisterFrameCallback render(%{public}p)", render);
//     auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::XComponentRender *>(render);
//     xComponentRender->UnregisterFrameCallback();
// }

#endif