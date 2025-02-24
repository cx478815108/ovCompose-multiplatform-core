package androidx.compose.ui.napi

import kotlin.native.ref.createCleaner
import kotlinx.coroutines.CoroutineName
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import platform.ohos.napi_ref
import platform.ohos.napi_value


internal val JsCleanerCoroutineScope =
    CoroutineScope(CoroutineName("JsCleanerCoroutineScope") + Dispatchers.Main)

open class JsObject(value: napi_value?) {

    private val jsValueRef: napi_ref? = JsEnv.createReference(value)

    private val cleaner = createCleaner(jsValueRef) {
        JsCleanerCoroutineScope.launch {
            JsEnv.deleteReference(it)
        }
    }

    val jsValue: napi_value? get() = JsEnv.getReferenceValue(jsValueRef)

    operator fun get(key: String): napi_value? {
        return JsEnv.getProperty(jsValue, key.nApiValue())
    }

    operator fun set(key: String, value: napi_value?) {
        JsEnv.setProperty(jsValue, key.nApiValue(), value)
    }

    fun call(name: String): napi_value? {
        val func = get(name)
        return JsEnv.callFunction(jsValue, func)
    }

    fun call(name: String, vararg args: napi_value?): napi_value? {
        val func = get(name)
        return JsEnv.callFunction(jsValue, func, *args)
    }

    fun call(name: String, vararg args: JsObject?): napi_value? {
        return call(name, *args.map { it?.jsValue }.toTypedArray())
    }

    operator fun String.invoke(value: napi_value?) {
        set(this, value)
    }

    operator fun String.invoke(value: Any?) {
        set(this, value.nApiValue())
    }

    override fun equals(other: Any?): Boolean {
        if (this === other) return true
        if (other !is JsObject) return false
        val targetJsValue = jsValue
        val srcJsValue = other.jsValue
        if (targetJsValue === srcJsValue) return true
        if (targetJsValue == null || srcJsValue == null) return false

        val srcNames = JsEnv.getAllPropertyNames(srcJsValue)
        val srcLength = JsEnv.getArrayLength(srcNames)

        val targetNames = JsEnv.getAllPropertyNames(targetJsValue)
        val targetLength = JsEnv.getArrayLength(targetNames)
        if (targetLength != srcLength) {
            return false
        }
        for (i in 0 until srcLength) {
            val srcKey = JsEnv.getElement(srcNames, i)
            val targetKey = JsEnv.getElement(targetNames, i)
            val srcValue = JsEnv.getProperty(srcJsValue, srcKey)
            val targetValue = JsEnv.getProperty(targetJsValue, targetKey)
            val ret = JsEnv.strictEquals(srcValue, targetValue)
            if (!ret) {
                return false
            }
        }
        return true
    }
}

fun js(block: (JsObject.() -> Unit)? = null): JsObject {
    val jsObject = JsObject(JsEnv.createObject())
    if (block != null) {
        jsObject.apply(block)
    }
    return jsObject
}