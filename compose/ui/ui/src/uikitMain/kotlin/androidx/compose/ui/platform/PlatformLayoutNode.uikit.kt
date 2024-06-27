package androidx.compose.ui.platform

import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.layout.positionInRoot
import androidx.compose.ui.node.LayoutNode
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection

private var nodeId = 0

internal actual class PlatformLayoutNode actual constructor(actual val layoutNode: LayoutNode) {

    val id = nodeId++

    init {
        println("$this: constructor")
    }

    actual fun insertAt(index: Int, node: PlatformLayoutNode) {
        println("$this: insertAt($index, $node)")
    }

    actual fun remove(node: PlatformLayoutNode) {
        println("$this: remove($node)")
    }

    actual fun removeAll() {
        println("$this: removeAll")
    }

    actual fun onSizeChange(width: Int, height: Int) {
        println("$this: onSizeChange($width, $height)")
    }

    actual fun onPositionChange(x: Int, y: Int, zIndex: Float) {
        println("$this: onPositionChange($x, $y, $zIndex)")
    }

    actual fun onNodePlaced() {
        println("$this: onNodePlaced")
    }

    actual fun onNodeNotPlaced() {
        println("$this: onNodeNotPlaced")
    }

    actual fun invalidate() {
        println("$this: invalidate")
    }

    actual fun updateLayerProperties(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density
    ) {
        println("$this: updateLayerProperties(scale=${scope.scaleX}x${scope.scaleY}, $layoutDirection, $density)")
    }

    override fun toString(): String {
        val coordinatesInfo = if (layoutNode.coordinates.isAttached) "${layoutNode.coordinates.positionInRoot().let{ "(${it.x}, ${it.y})" }}, ${layoutNode.coordinates.size}" else "not attached"
        return "PlatformNode@$id($coordinatesInfo)"
    }
}