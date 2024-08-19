package androidx.compose.ui.text

import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.Shadow
import androidx.compose.ui.graphics.drawscope.DrawStyle
import androidx.compose.ui.text.style.ResolvedTextDirection
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.Constraints

/**
 * IOS平台的Paragraph接口，实现文本的测量与绘制
 */
open class IOSParagraph(
    private val intrinsics: IOSParagraphIntrinsics,
    private val maxLines: Int,
    private val ellipsis: Boolean,
    private val constraints: Constraints
) : PublicParagraph {

    /**
     * 与Skia相同
     */
    override val width: Float
        get() = constraints.maxWidth.toFloat()

    /**
     * 测量后的文本高度
     */
    override val height: Float
        get() = intrinsics.localSize.y
    override val minIntrinsicWidth: Float
        get() = 0f

    /**
     * 测量后的文本最大宽度
     */
    override val maxIntrinsicWidth: Float
        get() = intrinsics.localSize.x
    override val firstBaseline: Float
        get() {
            // TODO：临时给个值，后续优先实现该接口
            return 10000f
        }
    override val lastBaseline: Float
        get() {
            // TODO：临时给个值，后续优先实现该接口
            return 5000f
        }
    override val didExceedMaxLines: Boolean
        get() = TODO("Not yet implemented")
    override val lineCount: Int
        get() = TODO("Not yet implemented")
    override val placeholderRects: List<Rect?>
        get() = TODO("Not yet implemented")

    override fun getPathForRange(start: Int, end: Int): Path {
        TODO("Not yet implemented")
    }

    override fun getCursorRect(offset: Int): Rect {
        TODO("Not yet implemented")
    }

    override fun getLineLeft(lineIndex: Int): Float {
        TODO("Not yet implemented")
    }

    override fun getLineRight(lineIndex: Int): Float {
        TODO("Not yet implemented")
    }

    override fun getLineTop(lineIndex: Int): Float {
        TODO("Not yet implemented")
    }

    override fun getLineBottom(lineIndex: Int): Float {
        TODO("Not yet implemented")
    }

    override fun getLineHeight(lineIndex: Int): Float {
        TODO("Not yet implemented")
    }

    override fun getLineWidth(lineIndex: Int): Float {
        TODO("Not yet implemented")
    }

    override fun getLineStart(lineIndex: Int): Int {
        TODO("Not yet implemented")
    }

    override fun getLineEnd(lineIndex: Int, visibleEnd: Boolean): Int {
        TODO("Not yet implemented")
    }

    override fun isLineEllipsized(lineIndex: Int): Boolean {
        TODO("Not yet implemented")
    }

    override fun getLineForOffset(offset: Int): Int {
        TODO("Not yet implemented")
    }

    override fun getHorizontalPosition(offset: Int, usePrimaryDirection: Boolean): Float {
        TODO("Not yet implemented")
    }

    override fun getParagraphDirection(offset: Int): ResolvedTextDirection {
        TODO("Not yet implemented")
    }

    override fun getBidiRunDirection(offset: Int): ResolvedTextDirection {
        TODO("Not yet implemented")
    }

    override fun getLineForVerticalPosition(vertical: Float): Int {
        TODO("Not yet implemented")
    }

    override fun getOffsetForPosition(position: Offset): Int {
        TODO("Not yet implemented")
    }

    override fun getBoundingBox(offset: Int): Rect {
        TODO("Not yet implemented")
    }

    override fun fillBoundingBoxes(range: TextRange, array: FloatArray, arrayStart: Int) {
        TODO("Not yet implemented")
    }

    override fun getWordBoundary(offset: Int): TextRange {
        TODO("Not yet implemented")
    }

    override fun paint(
        canvas: Canvas,
        color: Color,
        shadow: Shadow?,
        textDecoration: TextDecoration?
    ) {
        TODO("Not yet implemented")
    }

    override fun paint(
        canvas: Canvas,
        color: Color,
        shadow: Shadow?,
        textDecoration: TextDecoration?,
        drawStyle: DrawStyle?,
        blendMode: BlendMode
    ) {
        intrinsics.nativeParagraph.paint(canvas, color.value)
    }

    override fun paint(
        canvas: Canvas,
        brush: Brush,
        alpha: Float,
        shadow: Shadow?,
        textDecoration: TextDecoration?,
        drawStyle: DrawStyle?,
        blendMode: BlendMode
    ) {
        TODO("Not yet implemented")
    }
}