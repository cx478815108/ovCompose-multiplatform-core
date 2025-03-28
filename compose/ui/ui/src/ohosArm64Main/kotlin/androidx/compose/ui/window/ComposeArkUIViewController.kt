package androidx.compose.ui.window

import androidx.compose.runtime.Composable
import androidx.compose.ui.arkui.ArkUIViewController
import androidx.compose.ui.arkui.createControllerRef
import androidx.compose.ui.arkui.utils.androidx_compose_ui_arkui_utils_wrapped
import kotlinx.cinterop.COpaquePointer
import platform.ohos.napi_env
import platform.ohos.napi_value

/**
 * 创建一个包含 Compose UI 组件的 ComposeArkUIViewController，用于将 Compose UI 接入鸿蒙 ArkUI 视图体系
 *
 * @return 表示 [ArkUIViewController] 的不透明指针，通过 androidx_compose_ui_arkui_ArkUIViewController_* 系列 API 调用
 * @author gavinbaoliu
 * @since 2024/5/21
 */
// TODO: Gavin 2024/11/29 configure 需要外部注入参数，暂不开放此 API；后续升级鸿蒙 SDK，configure 完成逻辑内聚再开放
internal fun ComposeArkUIViewController(
    content: @Composable () -> Unit
): COpaquePointer = ComposeArkUIViewController(configure = {}, content = content)

/**
 * 创建一个包含 Compose UI 组件的 ComposeArkUIViewController，用于将 Compose UI 接入鸿蒙 ArkUI 视图体系
 *
 * @return 表示 [ArkUIViewController] 的不透明指针，通过 androidx_compose_ui_arkui_ArkUIViewController_* 系列 API 调用
 */
fun ComposeArkUIViewController(
    configure: ComposeArkUIViewControllerConfiguration.() -> Unit = {},
    content: @Composable () -> Unit
): COpaquePointer = ComposeArkUIViewContainer(
    configuration = ComposeArkUIViewControllerConfiguration().apply(configure),
    content = content
).createControllerRef()

// TODO: Gavin 2025/3/14 直接把 wrapped 包装到 ComposeArkUIViewController 函数内
fun ComposeArkUIViewControllerWrapped(env: napi_env, controller: COpaquePointer): napi_value {
    return androidx_compose_ui_arkui_utils_wrapped(env, controller) as napi_value
}