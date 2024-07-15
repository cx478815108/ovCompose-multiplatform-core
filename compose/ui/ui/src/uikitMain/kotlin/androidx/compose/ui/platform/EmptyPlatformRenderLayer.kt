package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.node.TextLayerProvider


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

    override fun addSubLayer(provider: TextLayerProvider) {

    }

    override fun adaptiveCanvas(): Canvas {
        TODO("Not yet implemented")
    }

    override fun prepareForDraw() {
    }
}