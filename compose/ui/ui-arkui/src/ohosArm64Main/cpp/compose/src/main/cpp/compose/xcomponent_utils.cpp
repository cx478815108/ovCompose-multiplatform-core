#include "xcomponent_utils.h"
#include "xcomponent_log.h"

namespace androidx::compose::ui::arkui::utils::XComponentUtils {
std::string GetXComponentId(OH_NativeXComponent *component) {
    if (component == nullptr) {
        LOGE("XComponentUtils: GetXComponentId: component is null");
        return "";
    }

    char id[OH_XCOMPONENT_ID_BUFFER_LEN_MAX] = {0};
    uint64_t idSize = OH_XCOMPONENT_ID_LEN_MAX + 1;

    auto status = OH_NativeXComponent_GetXComponentId(component, id, &idSize);
    if (status != OH_NATIVEXCOMPONENT_RESULT_SUCCESS) {
        LOGE("XComponentUtils: GetXComponentId: OH_NativeXComponent_GetXComponentId failed(%{public}d)", status);
        return "";
    }
    return std::string(id);
}
} // namespace androidx::compose::ui::arkui::utils::XComponentUtils