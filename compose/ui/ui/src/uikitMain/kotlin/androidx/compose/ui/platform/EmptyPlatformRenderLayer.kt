package androidx.compose.ui.platform


internal class EmptyPlatformRenderLayer : PlatformRenderLayer {
    override fun insertAt(index: Int, layer: PlatformRenderLayer) {
    }

    override fun removeFromSuperLayer() {
    }

    override fun removeAll() {
    }

    override fun setSize(width: Int, height: Int) {
    }

    override fun setPosition(x: Int, y: Int, zIndex: Float) {
    }

}