package androidx.compose.ui.napi

import kotlinx.cinterop.MemScope
import platform.ohos.napi_value

class JsArray(jsValue: napi_value?): JsObject(jsValue), Iterable<napi_value?> {

    val size: Int
        get() = JsEnv.getArrayLength(jsValue)

    operator fun get(index: Int): napi_value? {
        return JsEnv.getElement(jsValue, index)
    }

    operator fun set(index: Int, value: napi_value?) {
        JsEnv.setElement(jsValue, index, value)
    }

    override fun iterator(): Iterator<napi_value?> {
        return object : Iterator<napi_value?> {
            val size = this@JsArray.size
            var position = 0

            override fun hasNext(): Boolean {
                return position < size - 1
            }

            override fun next(): napi_value? {
                return get(position++)
            }
        }
    }
}