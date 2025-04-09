#ifndef ANDROIDX_COMPOSE_UI_ARKUI_UTILS_XCOMPONENTUTILS_H
#define ANDROIDX_COMPOSE_UI_ARKUI_UTILS_XCOMPONENTUTILS_H

#include <ace/xcomponent/native_interface_xcomponent.h>
#include <string>

const uint32_t OH_XCOMPONENT_ID_BUFFER_LEN_MAX = OH_XCOMPONENT_ID_LEN_MAX + 1;

namespace androidx::compose::ui::arkui::utils::XComponentUtils {
std::string GetXComponentId(OH_NativeXComponent *component);
} // namespace androidx::compose::ui::arkui::utils::XComponentUtils
#endif