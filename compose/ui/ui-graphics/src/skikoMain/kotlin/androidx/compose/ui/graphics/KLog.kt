package androidx.compose.ui.graphics

import kotlin.time.measureTime

const val isDebugLogEnabled = false
var isTraceActionEnabled = false

fun Any?.kLog(vararg values: Any?) {
    if (isDebugLogEnabled) {
        val tag = if (this == null) "" else "[${this::class.simpleName}]: "
        println("${tag}${values.joinToString()}")
    }
}

fun kLog(content: String) {
    if (isDebugLogEnabled) {
        println(content)
    }
}

inline fun traceAction(tag:String, action: () -> Unit) {
    if (!isTraceActionEnabled) {
        action()
        return
    }

    val cost = measureTime(action)
    println("$tag cost=$cost")
}