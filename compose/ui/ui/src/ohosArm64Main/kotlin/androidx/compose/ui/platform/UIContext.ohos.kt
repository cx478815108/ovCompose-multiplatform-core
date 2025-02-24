package androidx.compose.ui.platform

import androidx.compose.ui.napi.NapiValue
import androidx.compose.ui.napi.NapiValueImpl
import platform.ohos.napi_value

/**
 * Harmony ArkUI UIContext
 */
interface UIContext : NapiValue

internal class UIContextImpl(value: napi_value) : UIContext, NapiValue by NapiValueImpl(value)
