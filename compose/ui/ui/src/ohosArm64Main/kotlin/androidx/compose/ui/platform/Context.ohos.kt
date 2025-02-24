package androidx.compose.ui.platform

import androidx.compose.ui.napi.NapiValue
import androidx.compose.ui.napi.NapiValueImpl
import platform.ohos.napi_value

/**
 * Harmony ArkUI Context
 */
interface Context : NapiValue

internal class ContextImpl(value: napi_value) : Context, NapiValue by NapiValueImpl(value)
