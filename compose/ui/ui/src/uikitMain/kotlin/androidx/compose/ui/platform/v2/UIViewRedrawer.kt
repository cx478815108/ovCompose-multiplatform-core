@file:OptIn(ExperimentalForeignApi::class)

package androidx.compose.ui.platform.v2

import androidx.compose.ui.util.fastForEach
import androidx.compose.ui.window.Redrawer
import androidx.compose.ui.window.RedrawerCallbacks
import kotlinx.cinterop.ExperimentalForeignApi
import platform.Foundation.NSTimeInterval
import platform.QuartzCore.CACurrentMediaTime

internal class UIViewRedrawer(
    callbacks: RedrawerCallbacks
): Redrawer(callbacks) {

    private val canvas = DumpComposeCanvas()

    override fun draw(waitUntilCompletion: Boolean, targetTimestamp: NSTimeInterval) {
        if (!PerformanceTrace.enabled) {
            callbacks.render(canvas, targetTimestamp)
            callbacks.retrieveInteropTransaction().actions.fastForEach { it.invoke() }
            return
        }

        val vsyncId = PerformanceTrace.increaseVsyncId()
        PerformanceTrace.traceSync(TraceScene.DrawFrame.value, vsyncId) {
            callbacks.render(canvas, targetTimestamp)
            callbacks.retrieveInteropTransaction().actions.fastForEach { it.invoke() }
        }
    }
}