#ifndef ANDROIDX_COMPOSE_UI_ARKUI_UTILS_ARKUIVIEWCONTROLLERWRAPPER_H
#define ANDROIDX_COMPOSE_UI_ARKUI_UTILS_ARKUIVIEWCONTROLLERWRAPPER_H

#include "napi/native_api.h"

namespace androidx::compose::ui::arkui::utils::ArkUIViewControllerWrapper {
napi_value Wrapped(napi_env env, void *nativeController);
} // namespace androidx::compose::ui::arkui::utils::ArkUIViewControllerWrapper
#endif