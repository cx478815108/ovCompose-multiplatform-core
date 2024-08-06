package androidx.compose.ui.window

import androidx.compose.runtime.EnableIosRenderLayerV2
import kotlinx.cinterop.CValue
import platform.CoreGraphics.CGPoint
import platform.CoreGraphics.CGRectMake
import platform.UIKit.UIEvent
import platform.UIKit.UIView

internal class RenderingUIViewForUIViewBackend(
    private val component: RenderingComponentForUIView
) : UIView(
    CGRectMake(
        x = 0.0,
        y = 0.0,
        width = 1.0, // TODO: Non-zero size need to first render with ComposeSceneLayer
        height = 1.0
    )
) {

    override fun didMoveToWindow() {
        super.didMoveToWindow()
        EnableIosRenderLayerV2 = true
        component.didMoveToWindow()
    }

    override fun hitTest(point: CValue<CGPoint>, withEvent: UIEvent?): UIView? {
        val view =  super.hitTest(point, withEvent)
        return if (view === this) null else view
    }

    override fun canBecomeFirstResponder() = false
}