package androidx.compose.ui.window

import androidx.compose.runtime.MutableState
import androidx.compose.runtime.State
import androidx.compose.runtime.mutableStateOf
import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.interop.UIKitInteropTransaction
import androidx.compose.ui.platform.v2.UIViewRedrawer
import androidx.compose.ui.uikit.RenderBackend
import platform.Foundation.NSTimeInterval
import platform.QuartzCore.CAMetalLayer
import platform.UIKit.UIView

@Suppress("LeakingThis")
internal sealed class RenderingComponent<T: UIView> {

    interface Delegate {
        fun retrieveInteropTransaction(): UIKitInteropTransaction
        fun render(canvas: Canvas, targetTimestamp: NSTimeInterval)
    }

    var onAttachedToWindow: (() -> Unit)? = null

    private val _isReadyToShowContent: MutableState<Boolean> = mutableStateOf(false)
    val isReadyToShowContent: State<Boolean> = _isReadyToShowContent

    val view: T = createView()
    abstract val redrawer: Redrawer

    var isForcedToPresentWithTransactionEveryFrame : Boolean
        get() {
            return redrawer.isForcedToPresentWithTransactionEveryFrame
        }

        set(value) {
            redrawer.isForcedToPresentWithTransactionEveryFrame = value
        }

    protected abstract fun createView(): T

    open fun needRedrawSynchronously() = Unit

    fun needRedraw() = redrawer.needRedraw()

    fun didMoveToWindow() {
        val window = view.window ?: return

        val screen = window.screen
        view.contentScaleFactor = screen.scale
        redrawer.maximumFramesPerSecond = screen.maximumFramesPerSecond
        onAttachedToWindow?.invoke()
        _isReadyToShowContent.value = true
    }

    fun dispose() {
        redrawer.dispose()
    }
}

internal class RenderingComponentForSkia(renderDelegate: Delegate): RenderingComponent<RenderingUIView>() {
    override fun createView(): RenderingUIView {
        return RenderingUIView(this)
    }

    override val redrawer: MetalRedrawer = MetalRedrawer(
        view.layer as CAMetalLayer,
        callbacks = object : RedrawerCallbacks {
            override fun render(canvas: Canvas, targetTimestamp: NSTimeInterval) {
                renderDelegate.render(canvas, targetTimestamp)
            }

            override fun retrieveInteropTransaction(): UIKitInteropTransaction =
                renderDelegate.retrieveInteropTransaction()
        }
    )
}

internal class RenderingComponentForUIView(renderDelegate: Delegate): RenderingComponent<RenderingUIViewForUIViewBackend>() {
    override fun createView(): RenderingUIViewForUIViewBackend {
        return RenderingUIViewForUIViewBackend(this)
    }

    override fun needRedrawSynchronously() {
        view.drawSynchronouslyOnLayout = true
    }

    override val redrawer: UIViewRedrawer = UIViewRedrawer(object : RedrawerCallbacks {
        override fun render(canvas: Canvas, targetTimestamp: NSTimeInterval) {
            renderDelegate.render(canvas, targetTimestamp)
        }

        override fun retrieveInteropTransaction(): UIKitInteropTransaction =
            renderDelegate.retrieveInteropTransaction()
    })
}

internal fun RenderingComponent(
    backend: RenderBackend,
    renderDelegate: RenderingComponent.Delegate
): RenderingComponent<*> {
    return when (backend) {
        RenderBackend.Skia -> RenderingComponentForSkia(renderDelegate)
        RenderBackend.UIView -> RenderingComponentForUIView(renderDelegate)
    }
}