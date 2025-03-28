#include "xcomponent_holder.h"
#include "xcomponent_log.h"
#include "napi/native_api.h"
#include "arkui_view_controller_wrapper.h"

EXTERN_C_START
void androidx_compose_ui_arkui_utils_init(napi_env env, napi_value exports) {
    LOGI("androidx_compose_ui_arkui_utils_init: start");
    auto holder = androidx::compose::ui::arkui::utils::XComponentHolder::GetInstance();
    holder->InitXComponent(env, exports);
}
napi_value androidx_compose_ui_arkui_utils_wrapped(napi_env env, void *nativeController) {
    LOGI("androidx_compose_ui_arkui_utils_wrapped: start");
    return androidx::compose::ui::arkui::utils::ArkUIViewControllerWrapper::Wrapped(reinterpret_cast<napi_env>(env), nativeController);
}
EXTERN_C_END