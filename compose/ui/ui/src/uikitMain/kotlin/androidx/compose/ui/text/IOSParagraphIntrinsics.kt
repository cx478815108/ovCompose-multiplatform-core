package androidx.compose.ui.text

import androidx.compose.ui.text.AnnotatedString.Range
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Density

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

    override val minIntrinsicWidth: Float
        get() = 0f

    /**
     * 返回文本最大宽度
     */
    override val maxIntrinsicWidth: Float
        get() = Float.MAX_VALUE

}