package androidx.compose.ui.text

import androidx.compose.ui.platform.v2.nativefoundation.AdaptiveParagraph
import androidx.compose.ui.text.AnnotatedString.Range
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Density
import org.jetbrains.skia.Point

/**
 * 对齐SkiaParagraphIntrinsics的实现，完成文本测量，返回测量结果给到[maxIntrinsicWidth]以及[minIntrinsicWidth]提供文本最大宽度与最小宽度
 */
class IOSParagraphIntrinsics(
    val text: String,
    val style: TextStyle,
    private val spanStyles: List<Range<SpanStyle>>,
    private val placeholders: List<Range<Placeholder>>,
    val density: Density,
    private val fontFamilyResolver: FontFamily.Resolver,
    constraints: Constraints
) : ParagraphIntrinsics {

    internal val nativeParagraph = AdaptiveParagraph()

    /**
     * 在[IOSParagraph]将外部约束提供给文本进行测量，将文本测量结果保存
     */
    val localSize: Point = nativeParagraph.measureAndLayoutText(
        text,
        constraints.maxWidth.toFloat(),
        constraints.maxHeight.toFloat(),
        style.fontSize.value.toInt()
    ).scale(density.density)

    override val minIntrinsicWidth: Float
        get() = 0f

    /**
     * 返回文本最大宽度
     */
    override val maxIntrinsicWidth: Float
        get() = localSize.x
}