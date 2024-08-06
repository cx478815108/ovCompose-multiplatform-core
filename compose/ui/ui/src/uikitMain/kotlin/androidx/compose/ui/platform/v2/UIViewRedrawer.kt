@file:OptIn(ExperimentalForeignApi::class)

package androidx.compose.ui.platform.v2

import androidx.compose.ui.util.fastForEach
import androidx.compose.ui.window.Redrawer
import androidx.compose.ui.window.RedrawerCallbacks
import kotlinx.cinterop.ExperimentalForeignApi
import platform.Foundation.NSTimeInterval

internal class UIViewRedrawer(
    callbacks: RedrawerCallbacks
): Redrawer(callbacks) {

    private val canvas = DumpComposeCanvas()

    override fun draw(waitUntilCompletion: Boolean, targetTimestamp: NSTimeInterval) {
        if (!PerformanceTrace.enabled) {
            callbacks.retrieveInteropTransaction().actions.fastForEach { it.invoke() }
            callbacks.render(canvas, targetTimestamp)
            return
        }

        val vsyncId = PerformanceTrace.increaseVsyncId()
        PerformanceTrace.traceSync(TraceScene.DrawFrame.value, vsyncId) {
            callbacks.retrieveInteropTransaction().actions.fastForEach { it.invoke() }
            callbacks.render(canvas, targetTimestamp)
        }
    }
}