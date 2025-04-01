@file:Suppress("FunctionName")

package androidx.compose.ui.window

import androidx.compose.runtime.Composable
import androidx.compose.ui.arkui.ArkUIViewController
import androidx.compose.ui.arkui.createControllerNapiValue
import platform.ohos.napi_env
import platform.ohos.napi_value

/**
 * 创建一个包含 Compose UI 组件的 ComposeArkUIViewController，用于接入鸿蒙 ArkUI 视图体系
 *
 * @return [ArkUIViewController] 的 [napi_value]
 * @author gavinbaoliu
 * @since 2024/5/21
 */
fun ComposeArkUIViewController(
    env: napi_env,
    content: @Composable () -> Unit
): napi_value = ComposeArkUIViewController(env, configure = {}, content = content)

/**
 * 创建一个包含 Compose UI 组件的 ComposeArkUIViewController，用于接入鸿蒙 ArkUI 视图体系
 *
 * @return [ArkUIViewController] 的 [napi_value]
 */
fun ComposeArkUIViewController(
    env: napi_env,
    configure: ComposeArkUIViewControllerConfiguration.() -> Unit = {},
    content: @Composable () -> Unit
): napi_value =
    ComposeArkUIViewContainer(
        configuration = ComposeArkUIViewControllerConfiguration().apply(configure),
        content = content
    ).createControllerNapiValue(env)