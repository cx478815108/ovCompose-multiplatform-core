package androidx.compose.ui.interop

/**
 * 统计CMC内部与18255工程内部的核心函数，暂时没有考虑多线程的问题。
 */
object OhosTrace {

    var traceImpl: SyncTraceInterface? = null
        set(value) {
            if (traceImpl == null) {
                field = value
            }
        }

    var globalVsyncId: Long = 0
        private set

    fun increaseVsyncId(): Long {
        if (traceImpl != null) {
            globalVsyncId++
        }
        return globalVsyncId
    }

    inline fun <T> traceSync(sectionName: String, block: () -> T): T {
        traceImpl?.startTrace("$sectionName[VsyncId:$globalVsyncId]")
        val result = block()
        traceImpl?.endTrace()
        return result
    }
}

interface SyncTraceInterface {
    fun startTrace(scene: String)

    fun endTrace()
}
