package androidx.compose.ui.platform

import androidx.compose.ui.Modifier
import androidx.compose.ui.equalsRelaxed
import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.layout.positionInRoot
import androidx.compose.ui.node.LayoutNode
import androidx.compose.ui.node.ModifierNodeElement
import androidx.compose.ui.node.TextLayerProvider
import androidx.compose.ui.semantics.SemanticsProperties
import androidx.compose.ui.semantics.getOrNull
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.graphics.kLog

actual interface PlatformRenderLayer {

    var isHidden: Boolean

    fun insertAt(index: Int, layer: PlatformRenderLayer)

    fun removeFromSuperLayer()

    fun removeAll()

    fun setSize(width: Int, height: Int)

    fun setPosition(x: Float, y: Float, zIndex: Float)

    fun addSubLayer(provider: TextLayerProvider)

    companion object {
        private var renderLayerFactory: (() -> PlatformRenderLayer)? = null

        fun setPlatformRenderLayerFactory(factory: (() -> PlatformRenderLayer)?) {
            renderLayerFactory = factory
        }

        fun createPlatformRenderLayer(): PlatformRenderLayer {
            return renderLayerFactory?.invoke() ?: EmptyPlatformRenderLayer()
        }
    }

    actual fun adaptiveCanvas(): Canvas
    actual fun beginDraw()
    actual fun finishDraw()

    actual fun updateLayerProperties(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density
    )
}


private const val DEBUG = false
private var nodeId = 0

internal actual class PlatformLayoutNode actual constructor(actual val layoutNode: LayoutNode) {

    actual val id = nodeId++

    val tag: Any?
        get() {
            return if (layoutNode.isAttached) {
                layoutNode.collapsedSemantics?.getOrNull(SemanticsProperties.TestTag)
            } else "<not attached>"
        }

    private var width: Int = -1
    private var height: Int = -1

    private var x: Float = -1F
    private var y: Float = -1F
    private var zIndex: Float = -1F

    actual val renderLayer: PlatformRenderLayer = PlatformRenderLayer.createPlatformRenderLayer()

    actual fun insertAt(index: Int, node: PlatformLayoutNode) {
        if(DEBUG) kLog("$this: insertAt($index, $node)")
        renderLayer.insertAt(index, node.renderLayer)
    }

    actual fun remove(node: PlatformLayoutNode) {
        if(DEBUG) kLog("$this: remove($node)")
        node.renderLayer.removeFromSuperLayer()
    }

    actual fun removeAll() {
        if(DEBUG) kLog("$this: removeAll")
        renderLayer.removeAll()
    }

    actual fun onSizeChange(width: Int, height: Int) {
        if (this.width == width && this.height == height) return

        this.width = width
        this.height = height
        renderLayer.setSize(width, height)

        if(DEBUG) kLog("$this: onSizeChange($width, $height)")
    }

    actual fun onPositionChange(x: Float, y: Float, zIndex: Float) {
        if (this.x.equalsRelaxed(x) && this.y.equalsRelaxed(y) && this.zIndex.equalsRelaxed(zIndex)) return

        this.x = x
        this.y = y
        this.zIndex = zIndex
        renderLayer.setPosition(x, y, zIndex)

        if(DEBUG) kLog("$this: onPositionChange($x, $y, $zIndex)")
    }

    actual fun onNodePlaced() {
        if(DEBUG) kLog("$this: onNodePlaced")
        renderLayer.isHidden = false
    }

    actual fun onNodeNotPlaced() {
        if(DEBUG) kLog("$this: onNodeNotPlaced")
        renderLayer.isHidden = true
    }

    actual fun invalidate() {
        if(DEBUG) kLog("$this: invalidate")
    }

    actual fun updateLayerProperties(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density
    ) {
        if(DEBUG) kLog("$this: updateLayerProperties(scale=${scope.scaleX}x${scope.scaleY}, shape = ${scope.shape}$layoutDirection, $density)")
        renderLayer.updateLayerProperties(scope, layoutDirection, density)
    }

    override fun toString(): String {
        val coordinatesInfo = if (layoutNode.outerCoordinator.isAttached) "${
            layoutNode.outerCoordinator.positionInRoot().let { "(${it.x}, ${it.y})" }
        }, ${layoutNode.outerCoordinator.size}" else "not attached"
        return "PlatformNode@$id-$tag($coordinatesInfo)[${layoutNode.getModifierInfo().map { it.modifier }.filterIsInstance<ModifierNodeElement<*>>().mapNotNull { it::class.simpleName }.joinToString()}|layer=${layoutNode.outerLayer}]"
    }

    actual fun addSubLayer(layoutNode: LayoutNode) {
        findTextMetaProvider(layoutNode)?.let {
            this@PlatformLayoutNode.renderLayer.addSubLayer(it)
        }
    }

    private fun findTextMetaProvider(layoutNode: LayoutNode): TextLayerProvider? {
        var head: Modifier.Node? = layoutNode.nodes.head
        while (head != null) {
            if (head is TextLayerProvider) {
                return head
            }
            head = head.child;
        }
        return null
    }
}