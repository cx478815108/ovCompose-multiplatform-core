package androidx.compose.ui.platform.v2.nativefoundation

import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.uikit.utils.ITMMComposeTextProtocol
import androidx.compose.ui.uikit.utils.TMMComposeTextCreate
import kotlinx.cinterop.useContents
import org.jetbrains.skia.Point
import platform.QuartzCore.CALayer

interface IOSNativeParagraph {

    fun measureAndLayoutText(
        text: String,
        maxWidth: Float,
        maxHeight: Float,
        fontSize: Int
    ): Point

    fun paint(canvas: Canvas, color: ULong)
}

internal class AdaptiveParagraph : IOSNativeParagraph {
    /** IOS Native的协议对象，通过[TMMComposeTextCreate]接口创建 */
    private val nativeProtocol: ITMMComposeTextProtocol = TMMComposeTextCreate()

    /** 文本测量，返回的[Point]中[Point.x]代表宽度，[Point.y]代表高度 */
    override fun measureAndLayoutText(
        text: String,
        maxWidth: Float,
        maxHeight: Float,
        fontSize: Int
    ): Point {
        val point = nativeProtocol.measureAndLayoutText(text, maxWidth, maxHeight, fontSize)
        val result = point.useContents {
            Point(x.toFloat(), y.toFloat())
        }
        return result
    }

    /** 文本绘制接口，将文本绘制到[CALayer]上，然后将CALayer添加到[AdaptiveCanvas]中 */
    override fun paint(canvas: Canvas, color: ULong) {
        val adaptiveCanvas = canvas as AdaptiveCanvas
        nativeProtocol.paint(adaptiveCanvas.view, color)
        adaptiveCanvas.drawLayer(nativeProtocol as CALayer)
    }
}