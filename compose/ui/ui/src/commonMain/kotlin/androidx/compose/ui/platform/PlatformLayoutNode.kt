package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.node.LayoutNode
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection

expect interface PlatformRenderLayer {
    fun adaptiveCanvas() : Canvas

    fun beginDraw()

    fun finishDraw()

    fun updateLayerProperties(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density
    )
}

internal expect class PlatformLayoutNode(layoutNode: LayoutNode) {

    val renderLayer: PlatformRenderLayer

    val id: Int
    val layoutNode: LayoutNode

    /**
     * Called from [androidx.compose.ui.node.LayoutNode.insertAt]
     */
    fun insertAt(index: Int, node: PlatformLayoutNode)

    /**
     * See [androidx.compose.ui.node.LayoutNode.removeAt]
     */
    fun remove(node: PlatformLayoutNode)

    /**
     * See [androidx.compose.ui.node.LayoutNode.removeAll].
     */
    fun removeAll()


    fun onSizeChange(width: Int, height: Int)
    fun onPositionChange(x: Float, y: Float, zIndex: Float)

    fun onNodePlaced()
    fun onNodeNotPlaced()

    fun invalidate()

    fun updateLayerProperties(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density,
    )

    fun addSubLayer(layoutNode: LayoutNode)
}