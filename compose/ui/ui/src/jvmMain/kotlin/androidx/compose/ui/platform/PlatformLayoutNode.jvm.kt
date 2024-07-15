package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.node.LayoutNode
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection

actual interface PlatformRenderLayer {
    actual fun adaptiveCanvas(): Canvas

    actual fun prepareForDraw()
}

private class EmptyRenderLayer : PlatformRenderLayer {
    override fun adaptiveCanvas(): Canvas = TODO("暂时不用处理")
    override fun prepareForDraw() {
        TODO("Not yet implemented")
    }
}


internal actual class PlatformLayoutNode actual constructor(actual val layoutNode: LayoutNode) {

    actual val renderLayer: PlatformRenderLayer = EmptyRenderLayer()

    actual fun insertAt(index: Int, node: PlatformLayoutNode) {
    }

    actual fun remove(node: PlatformLayoutNode) {
    }

    actual fun removeAll() {
    }

    actual fun onSizeChange(width: Int, height: Int) {
    }

    actual fun onPositionChange(x: Float, y: Float, zIndex: Float) {
    }

    actual fun onNodePlaced() {
    }

    actual fun onNodeNotPlaced() {
    }

    actual fun invalidate() {
    }

    actual fun updateLayerProperties(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density
    ) {
    }

    actual val id: Int
        get() = 0

    actual fun setBackgroundColor(color: Color) {
    }

    actual fun addSubLayer(layoutNode: LayoutNode) {
    }

}