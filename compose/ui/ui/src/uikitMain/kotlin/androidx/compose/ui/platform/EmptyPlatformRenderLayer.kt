package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.node.TextLayerProvider
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection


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

    override fun addSubLayer(provider: TextLayerProvider) {

    }

    override fun adaptiveCanvas(): Canvas {
        TODO("Not yet implemented")
    }

    override fun beginDraw() {
    }

    override fun finishDraw() {
    }

    override fun updateLayerProperties(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density
    ) {
    }
}