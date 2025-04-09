package androidx.compose.ui.interop

import platform.ohos.OH_HiTrace_FinishTrace
import platform.ohos.OH_HiTrace_StartTrace

/**
 * 统计CMC内部与18255工程内部的核心函数，暂时没有考虑多线程的问题。
 */
object OhosTrace {

    private val DefaultTrace = object : SyncTraceInterface {
        override fun startTrace(scene: String) {
            OH_HiTrace_StartTrace(scene)
        }

        override fun endTrace() {
            OH_HiTrace_FinishTrace()
        }
    }

    var traceImpl: SyncTraceInterface? = DefaultTrace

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
