package androidx.compose.ui.text

import androidx.compose.ui.platform.toTMMNativeDecorator
import androidx.compose.ui.platform.toTMMNativeItalicType
import androidx.compose.ui.platform.toUIFontWeight
import androidx.compose.ui.text.AnnotatedString.Range
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.uikit.utils.TMMComposeTextSpanAttributes
import androidx.compose.ui.uikit.utils.TMMNativeItalicType
import androidx.compose.ui.uikit.utils.TMMNativeTextDecorator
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

    /**
     * 将富文本信息转换成[TMMComposeTextSpanAttributes]数组
     */
    internal fun createSpanStyleList(): List<TMMComposeTextSpanAttributes> {
        if (spanStyles.isEmpty()) {
            return emptyList()
        }
        return MutableList(spanStyles.size) { index ->
            spanStyles[index].toTMMComposeTextSpanStyle()
        }
    }

    /**
     * 将[Range<SpanStyle>]转换成[TMMComposeTextSpanAttributes]
     */
    private fun Range<SpanStyle>.toTMMComposeTextSpanStyle(): TMMComposeTextSpanAttributes {
        return TMMComposeTextSpanAttributes(
            start = this.start,
            end = this.end,
            fontSize = this.item.fontSize.value.toInt(),
            fontWeight = this.item.fontWeight?.toUIFontWeight() ?: 0.0,
            // 默认的letterSpace是Unspecified，是Nan
            letterSpace = this.item.letterSpacing.value,
            fontFamily = null,
            foregroundColor = this.item.color.value,
            backgroundColor = this.item.background.value,
            // 由于富文本展示的斜体效果需要与整体文本设置结合展示，所以需要判断外部是否有设置斜体
            italicType = this.item.fontStyle?.toTMMNativeItalicType()
                ?: TMMNativeItalicType.TMMNativeItalicNone,
            textDecorator = this.item.textDecoration?.toTMMNativeDecorator()
                ?: TMMNativeTextDecorator.TMMNativeTextDecoratorNone
        )
    }
}