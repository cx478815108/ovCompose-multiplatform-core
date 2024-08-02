package androidx.compose.ui.window

import androidx.compose.runtime.EnableIosRenderLayerV2
import platform.CoreGraphics.CGRectMake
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

    override fun canBecomeFirstResponder() = false
}