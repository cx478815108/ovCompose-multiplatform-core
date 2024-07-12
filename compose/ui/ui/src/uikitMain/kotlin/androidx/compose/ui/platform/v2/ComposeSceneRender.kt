package androidx.compose.ui.platform.v2

import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.Canvas

class ComposeSceneRender(
    val onDraw: (canvas: Canvas, timestamp: Long) -> Unit
) {
    private val emptyCanvas = NativeEmptyCanvas()
    private var renderRect = Rect(0f, 0f, 0f, 0f)

    fun setSize(width: Int, height: Int) {
        this.renderRect = Rect(0f, 0f, width.toFloat(), height.toFloat())
    }

    fun draw(timestamp: Long) {
        onDraw(emptyCanvas, timestamp)
    }
}