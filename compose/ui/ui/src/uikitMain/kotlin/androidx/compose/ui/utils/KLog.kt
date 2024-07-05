package androidx.compose.ui.utils

const val isDebugLogEnabled = true

fun Any?.kLog(vararg values: Any?) {
    if (isDebugLogEnabled) {
        val tag = if (this == null) "" else "[${this::class.simpleName}]: "
        println("${tag}${values.joinToString()}")
    }
}