#ifndef ANDROIDX_COMPOSE_UI_ARKUI_UTILS_XCOMPONENTHOLDER_H
#define ANDROIDX_COMPOSE_UI_ARKUI_UTILS_XCOMPONENTHOLDER_H

#include <ace/xcomponent/native_interface_xcomponent.h>
#include <unordered_map>
#include <string>
#include "napi/native_api.h"

namespace androidx::compose::ui::arkui::utils {
typedef struct ArkUIViewController ArkUIViewController;
class XComponentRender;
class XComponentHolder {
public:
    ~XComponentHolder();

    static XComponentHolder *GetInstance();

    void InitXComponent(napi_env env, napi_value exports);
    void InitArkViewController(napi_env env, const std::string &id, ArkUIViewController *controller);

    void RemoveXComponentRender(const std::string &id);
    void RemoveArkUIViewController(const std::string &id);

    XComponentRender *GetXComponentRender(const std::string &id) const;
    XComponentRender *GetXComponentRender(OH_NativeXComponent *component) const;
    ArkUIViewController *GetArkUIViewController(const std::string &id) const;
    ArkUIViewController *GetArkUIViewController(OH_NativeXComponent *component) const;

private:
    static XComponentHolder instance;

    std::unordered_map<std::string, XComponentRender *> renderMap;
    std::unordered_map<std::string, ArkUIViewController *> controllerMap;
};
} // namespace androidx::compose::ui::arkui::utils

#endif