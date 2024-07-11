package androidx.compose.ui.graphics

const val isDebugLogEnabled = false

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