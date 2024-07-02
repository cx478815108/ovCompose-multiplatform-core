package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color


internal class EmptyPlatformRenderLayer : PlatformRenderLayer {
    override var isHidden: Boolean = false

    override fun insertAt(index: Int, layer: PlatformRenderLayer) {
    }

    override fun removeFromSuperLayer() {
    }

    override fun removeAll() {
    }

    override fun setSize(width: Int, height: Int) {
    }

    override fun setPosition(x: Float, y: Float, zIndex: Float) {
    }

    override fun setBackgroundColor(color: Color) {

    }

    override fun adaptiveCanvas(): Canvas {
        TODO("Not yet implemented")
    }
}