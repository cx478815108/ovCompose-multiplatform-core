package androidx.compose.ui

var isLogEnabled = false

/* 全局调试用的 log */
fun kLog(log: String) {
    if (isLogEnabled) {
        println("/// $log")
    }
}