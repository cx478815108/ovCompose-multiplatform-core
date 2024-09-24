package androidx.compose.ui.napi

import kotlinx.cinterop.COpaquePointer
import platform.ohos.napi_value

inline fun String.nApiValue(): napi_value? {
    return JsEnv.createStringUtf8(this)
}

inline fun Boolean.nApiValue(): napi_value? {
    return JsEnv.getBoolean(this)
}

inline fun Int.nApiValue(): napi_value? {
    return JsEnv.createInt32(this)
}

inline fun Long.nApiValue(): napi_value? {
    return JsEnv.createInt64(this)
}

inline fun Float.nApiValue(): napi_value? {
    return JsEnv.createFloat(this)
}

inline fun Double.nApiValue(): napi_value? {
    return JsEnv.createDouble(this)
}

@Suppress("UNCHECKED_CAST")
fun Any?.nApiValue(): napi_value? {
    return when(this) {
        null -> null
        is COpaquePointer -> this as? napi_value
        is Int -> this.nApiValue()
        is Float -> this.nApiValue()
        is Double -> this.nApiValue()
        is String -> this.nApiValue()
        is Boolean -> this.nApiValue()
        is Unit -> JsEnv.getUndefined()
        else -> {
            throw IllegalArgumentException("Unsupported type: ${this::class}")
        }
    }
}