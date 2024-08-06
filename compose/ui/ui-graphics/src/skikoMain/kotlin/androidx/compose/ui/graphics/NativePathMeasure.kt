package androidx.compose.ui.graphics

import androidx.compose.ui.geometry.Offset

class NativePathMeasure : PathMeasure {
    private var path: Path? = null
    override val length: Float
        get() = 0f

    override fun getSegment(
        startDistance: Float,
        stopDistance: Float,
        destination: Path,
        startWithMoveTo: Boolean
    ): Boolean {
        if (destination != path) {
            destination.reset()
            destination.addPath(path ?: Path())
        }
        return stopDistance > startDistance
    }

    override fun setPath(path: Path?, forceClosed: Boolean) {
        // TODO: 只进行了赋值，未做任何处理
        this.path = path
    }

    override fun getPosition(distance: Float): Offset {
        // TODO: 先返回默认值 这里暂时无法对齐 SkiaPathMeasure
        return Offset.Zero
    }

    override fun getTangent(distance: Float): Offset {
        // TODO: 先返回默认值 这里暂时无法对齐 SkiaPathMeasure
        return Offset.Zero
    }
}