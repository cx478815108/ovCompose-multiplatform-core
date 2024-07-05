package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.layout.IntrinsicMeasurable
import androidx.compose.ui.layout.IntrinsicMeasureScope
import androidx.compose.ui.layout.Measurable
import androidx.compose.ui.layout.MeasureResult
import androidx.compose.ui.layout.MeasureScope
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Constraints
import platform.UIKit.UIFont
import platform.UIKit.UILabel

private const val bigConstraintValue = (1 shl 18) - 1
private const val mediumConstraintValue = (1 shl 16) - 1
private const val smallConstraintValue = (1 shl 15) - 1
private const val tinyConstraintValue = (1 shl 13) - 1

/**
 * IOS平台的文本节点
 */
class IOSTextNode : PlatformTextNode {
    private val uiLabel = UILabel()

    override fun updateLayoutRelatedArgs(
        style: TextStyle,
        minLines: Int,
        maxLines: Int,
        softWrap: Boolean,
        fontFamilyResolver: FontFamily.Resolver,
        overflow: TextOverflow,
        color: Color
    ): Boolean {
        // TODO：属性对齐UiLabel
        uiLabel.font = UIFont.systemFontOfSize(
            fontSize = style.fontSize.value.toDouble(),
            weight = style.fontWeight?.weight?.toDouble() ?: FontWeight.Thin.weight.toDouble()
        )
        uiLabel.setTextColor(color.toUIColor())
        uiLabel.numberOfLines = maxLines.toLong()
        return true
    }

    override fun updateText(text: String): Boolean {
        if (text == uiLabel.text) {
            return false
        }
        uiLabel.text = text
        return true
    }

    override fun ContentDrawScope.draw() {
        // DO Nothing
    }

    override fun IntrinsicMeasureScope.maxIntrinsicHeight(
        measurable: IntrinsicMeasurable,
        width: Int
    ): Int {
        // TODO：替换iOS平台实现
        return 10000;
    }

    override fun IntrinsicMeasureScope.maxIntrinsicWidth(
        measurable: IntrinsicMeasurable,
        height: Int
    ): Int {
        // TODO：替换iOS平台实现
        return 10000;
    }

    override fun IntrinsicMeasureScope.minIntrinsicHeight(
        measurable: IntrinsicMeasurable,
        width: Int
    ): Int {
        // TODO：替换iOS平台实现
        return 20;
    }

    override fun IntrinsicMeasureScope.minIntrinsicWidth(
        measurable: IntrinsicMeasurable,
        height: Int
    ): Int {
        // TODO：替换iOS平台实现
        return 20;
    }

    override fun MeasureScope.measure(
        measurable: Measurable,
        constraints: Constraints
    ): MeasureResult {
        // TODO：替换iOS平台实现
        val layoutWidth = 1000
        val layoutHeight = 300
        val placeable = measurable.measure(
            Constraints.fixedCoerceHeightAndWidthForBits(
                layoutWidth,
                layoutHeight
            )
        )
        return layout(layoutWidth, layoutHeight) {
            placeable.place(0, 0)
        }
    }

    private fun Constraints.Companion.fixedCoerceHeightAndWidthForBits(
        width: Int,
        height: Int
    ): Constraints {
        val safeWidth = minOf(width, bigConstraintValue - 1)
        val safeHeight = when {
            safeWidth < tinyConstraintValue -> minOf(height, bigConstraintValue - 1)
            safeWidth < smallConstraintValue -> minOf(height, mediumConstraintValue - 1)
            safeWidth < mediumConstraintValue -> minOf(height, smallConstraintValue - 1)
            else -> minOf(height, tinyConstraintValue - 1)
        }
        return fixed(safeWidth, safeHeight)
    }

    override fun getLayer(): Any = uiLabel.layer
}