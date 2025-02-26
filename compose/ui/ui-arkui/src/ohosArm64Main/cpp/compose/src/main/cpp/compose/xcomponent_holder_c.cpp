#include "xcomponent_holder.h"
#include "xcomponent_log.h"
#include "napi/native_api.h"

EXTERN_C_START
void androidx_compose_ui_arkui_utils_xcomponent_holder_c_init(void *env, void *exports) {
    LOGI("androidx_compose_ui_arkui_xcomponent_holder_c_init: start");
    auto holder = androidx::compose::ui::arkui::utils::XComponentHolder::GetInstance();
    holder->InitXComponent(reinterpret_cast<napi_env>(env), reinterpret_cast<napi_value>(exports));
}
EXTERN_C_END