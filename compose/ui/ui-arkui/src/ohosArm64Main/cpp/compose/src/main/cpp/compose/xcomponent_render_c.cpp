#include "xcomponent_render.h"
#include "xcomponent_log.h"
#include "napi/native_api.h"

EXTERN_C_START
bool androidx_compose_ui_arkui_utils_xcomponent_c_prepareDraw(void *render) {
    LOGI("androidx_compose_ui_arkui_xcomponent_c_prepareDraw render(%{public}p)", render);
    auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::utils::XComponentRender *>(render);
    return xComponentRender->EglPrepareDraw();
}

bool androidx_compose_ui_arkui_utils_xcomponent_c_finishDraw(void *render) {
    LOGI("androidx_compose_ui_arkui_xcomponent_c_finishDraw render(%{public}p)", render);
    auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::utils::XComponentRender *>(render);
    return xComponentRender->EglFinishDraw();
}

// extern "C" void androidx_compose_ui_arkui_utils_xcomponent_c_registerFrameCallback(void *render) {
//     LOGI("androidx_compose_ui_arkui_xcomponent_c_registerFrameCallback render(%{public}p)", render);
//     auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::XComponentRender *>(render);
//     xComponentRender->RegisterFrameCallback();
// }
//
// extern "C" void androidx_compose_ui_arkui_utils_xcomponent_c_unregisterFrameCallback(void *render) {
//     LOGI("androidx_compose_ui_arkui_xcomponent_c_unregisterFrameCallback render(%{public}p)", render);
//     auto xComponentRender = reinterpret_cast<androidx::compose::ui::arkui::XComponentRender *>(render);
//     xComponentRender->UnregisterFrameCallback();
// }
EXTERN_C_END