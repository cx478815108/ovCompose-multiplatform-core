@file:Suppress("FunctionName")

package androidx.compose.export.ui.arkui

import androidx.compose.export.annotation.InternalExportApi
import androidx.compose.ui.arkui.utils.androidx_compose_ui_arkui_utils_init
import platform.ohos.napi_env
import platform.ohos.napi_value

@InternalExportApi
@CName("androidx_compose_ui_arkui_init")
fun _Export_ArkUIViewInitializer_init(env: napi_env, exports: napi_value) =
    androidx_compose_ui_arkui_utils_init(env, exports)