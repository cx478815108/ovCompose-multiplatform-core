package androidx.compose.ui.platform

import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.Shadow
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.DrawStyle
import androidx.compose.ui.layout.IntrinsicMeasurable
import androidx.compose.ui.layout.IntrinsicMeasureScope
import androidx.compose.ui.layout.Measurable
import androidx.compose.ui.layout.MeasureResult
import androidx.compose.ui.layout.MeasureScope
import androidx.compose.ui.text.Paragraph
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Constraints

/**
 * 文本平台的代理节点，用于替代Skiko的文本测量、渲染等逻辑
 */
interface PlatformTextNode {

    /**
     * 更新Style以及其他相关参数
     * @return 样式是否改变
     */
    fun updateLayoutRelatedArgs(
        style: TextStyle,
        minLines: Int,
        maxLines: Int,
        softWrap: Boolean,
        fontFamilyResolver: FontFamily.Resolver,
        overflow: TextOverflow,
        color: Color
    ): Boolean

    /**
     * 更新文本
     * @return 文本是否改变
     */
    fun updateText(text: String): Boolean

    /**
     * 文本绘制接口
     */
    fun ContentDrawScope.draw()

    /**
     * 返回最大高度
     */
    fun IntrinsicMeasureScope.maxIntrinsicHeight(
        measurable: IntrinsicMeasurable,
        width: Int
    ): Int

    /**
     * 返回最大宽度
     */
    fun IntrinsicMeasureScope.maxIntrinsicWidth(
        measurable: IntrinsicMeasurable,
        height: Int
    ): Int

    /**
     * 返回最小高度
     */
    fun IntrinsicMeasureScope.minIntrinsicHeight(
        measurable: IntrinsicMeasurable,
        width: Int
    ): Int

    /**
     * 返回最小宽度
     */
    fun IntrinsicMeasureScope.minIntrinsicWidth(
        measurable: IntrinsicMeasurable,
        height: Int
    ): Int

    /**
     * 使用平台方案测量文本
     */
    fun MeasureScope.measure(
        measurable: Measurable,
        constraints: Constraints
    ): MeasureResult?

    /**
     * 返回平台的Layer
     */
    fun getLayer(): Any?

    /**
     * bitmap渲染成iOS图片
     */
    fun renderTextImage(
        imageBitmap: ImageBitmap?,
        width: Int,
        height: Int
    ): Unit
}