package androidx.compose.ui.text

import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ColorProducer
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.Shadow
import androidx.compose.ui.graphics.drawscope.DrawStyle
import androidx.compose.ui.graphics.isSpecified
import androidx.compose.ui.platform.toNSTextAlignment
import androidx.compose.ui.platform.toSp
import androidx.compose.ui.platform.toUIFontWeight
import androidx.compose.ui.platform.v2.nativefoundation.AdaptiveCanvas
import androidx.compose.ui.text.style.ResolvedTextDirection
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.uikit.utils.ITMMComposeTextProtocol
import androidx.compose.ui.uikit.utils.TMMComposeTextCreate
import androidx.compose.ui.uikit.utils.TMMComposeTextAttributes
import androidx.compose.ui.unit.Constraints
import kotlinx.cinterop.useContents
import org.jetbrains.skia.Point
import platform.QuartzCore.CALayer
import platform.UIKit.UIFontWeightRegular

/**
 * IOS平台的Paragraph接口，实现文本的测量与绘制
 */
open class IOSParagraph(
    private val intrinsics: IOSParagraphIntrinsics,
    private val maxLines: Int,
    private val ellipsis: Boolean,
    private val constraints: Constraints
) : PublicParagraph {

    private val nativeParagraph: ITMMComposeTextProtocol = TMMComposeTextCreate()

    /**
     * 在[IOSParagraph]将外部约束提供给文本进行测量，将文本测量结果保存
     */
    private val localSize: Point by lazy {
        nativeParagraph.measureAndLayout(
            intrinsics.style.toTMMComposeTextAttributes(intrinsics.text),
            constraints.maxWidth.toFloat(),
            constraints.maxHeight.toFloat()
        ).useContents {
            Point(
                x.toFloat() * intrinsics.density.density,
                y.toFloat() * intrinsics.density.density
            )
        }
    }

    /**
     * 将[TextStyle]转换成IOS上的[TMMComposeTextStyle]
     */
    private fun TextStyle.toTMMComposeTextAttributes(content :String): TMMComposeTextAttributes {
        val textAttributes = TMMComposeTextAttributes()
        textAttributes.content = content
        textAttributes.fontSize = fontSize.value.toInt()
        textAttributes.fontWeight = fontWeight?.toUIFontWeight() ?: UIFontWeightRegular
        textAttributes.align = textAlign.toNSTextAlignment()
        textAttributes.lineHeight = lineHeight.value
        textAttributes.letterSpace = letterSpacing.toSp(textAttributes.fontSize)
        textAttributes.maxLines = this@IOSParagraph.maxLines
        textAttributes.backgroundColor = background.value
        return textAttributes
    }

    override var overrideColor: ColorProducer? = null
    /**
     * 与Skia相同
     */
    override val width: Float
        get() = constraints.maxWidth.toFloat()

    /**
     * 测量后的文本高度
     */
    override val height: Float
        get() = localSize.y
    override val minIntrinsicWidth: Float
        get() = 0f

    /**
     * 测量后的文本最大宽度
     */
    override val maxIntrinsicWidth: Float
        get() = localSize.x
    override val firstBaseline: Float
        get() = nativeParagraph.getFirstBaseline().toFloat()
    override val lastBaseline: Float
        get() = nativeParagraph.getLastBaseline().toFloat()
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
        val adaptiveCanvas = canvas as AdaptiveCanvas
        nativeParagraph.paint(adaptiveCanvas.view, color.value)
        adaptiveCanvas.drawLayer(nativeParagraph as CALayer)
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
        val adaptiveCanvas = canvas as AdaptiveCanvas
        // TODO: Brush是类似LinearGradient的渐变色，待支持
        nativeParagraph.paint(adaptiveCanvas.view, Color.Red.value)
        adaptiveCanvas.drawLayer(nativeParagraph as CALayer)
    }
}