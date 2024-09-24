package androidx.compose.ui.napi

import kotlinx.cinterop.COpaquePointer
import platform.ohos.napi_callback_info
import platform.ohos.napi_value

class JsCallContext(
    val jsThis: napi_value?,
    val arguments: List<napi_value?>,
    val data: COpaquePointer?
)

fun JsCallContext(callbackInfo: napi_callback_info?) = JsEnv.getCbInfo(callbackInfo)