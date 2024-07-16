package androidx.compose.ui.platform

import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.Shadow
import androidx.compose.ui.graphics.asComposeCanvas
import androidx.compose.ui.graphics.asComposeImageBitmap
import androidx.compose.ui.graphics.asSkiaBitmap
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.graphics.drawscope.DrawStyle
import androidx.compose.ui.layout.IntrinsicMeasurable
import androidx.compose.ui.layout.IntrinsicMeasureScope
import androidx.compose.ui.layout.Measurable
import androidx.compose.ui.layout.MeasureResult
import androidx.compose.ui.layout.MeasureScope
import androidx.compose.ui.text.MultiParagraph
import androidx.compose.ui.text.Paragraph
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Density
import kotlinx.cinterop.addressOf
import kotlinx.cinterop.cValuesOf
import kotlinx.cinterop.getRawValue
import kotlinx.cinterop.pin
import kotlinx.cinterop.toCValues
import kotlinx.cinterop.useContents
import kotlinx.cinterop.usePinned
import org.jetbrains.skia.Bitmap
import org.jetbrains.skia.ColorAlphaType
import org.jetbrains.skia.ColorType
import org.jetbrains.skia.ImageInfo
import org.jetbrains.skia.Pixmap
import platform.CoreFoundation.CFRelease
import platform.CoreGraphics.CGBitmapContextCreate
import platform.CoreGraphics.CGBitmapContextCreateImage
import platform.CoreGraphics.CGBitmapContextGetData
import platform.CoreGraphics.CGBitmapInfo
import platform.CoreGraphics.CGBlendMode
import platform.CoreGraphics.CGColorRenderingIntent
import platform.CoreGraphics.CGColorSpaceCreateDeviceRGB
import platform.CoreGraphics.CGColorSpaceRelease
import platform.CoreGraphics.CGContextDrawImage
import platform.CoreGraphics.CGContextFillRect
import platform.CoreGraphics.CGContextRelease
import platform.CoreGraphics.CGContextScaleCTM
import platform.CoreGraphics.CGContextSetBlendMode
import platform.CoreGraphics.CGContextSetFillColor
import platform.CoreGraphics.CGContextTranslateCTM
import platform.CoreGraphics.CGDataProviderCreateWithData
import platform.CoreGraphics.CGFloatVar
import platform.CoreGraphics.CGImageAlphaInfo
import platform.CoreGraphics.CGImageCreate
import platform.CoreGraphics.CGImageRef
import platform.CoreGraphics.CGImageRelease
import platform.CoreGraphics.CGRectMake
import platform.CoreGraphics.CGSize
import platform.CoreGraphics.CGSizeMake
import platform.CoreGraphics.kCGBitmapByteOrder16Little
import platform.CoreGraphics.kCGBitmapByteOrder32Big
import platform.CoreGraphics.kCGBitmapByteOrder32Little
import platform.UIKit.UIColor
import platform.UIKit.UIGraphicsBeginImageContext
import platform.UIKit.UIGraphicsBeginImageContextWithOptions
import platform.UIKit.UIGraphicsEndImageContext
import platform.UIKit.UIGraphicsGetCurrentContext
import platform.UIKit.UIGraphicsGetImageFromCurrentImageContext
import platform.UIKit.UIImage
import platform.UIKit.UIImageView
import platform.UIKit.UILabel
import platform.UIKit.UIScreen
import platform.UIKit.UIView
import platform.posix.memcpy
import platform.posix.size_t
import org.jetbrains.skia.Canvas as SkiaCanvas
import org.jetbrains.skia.Paint as SkiaPaint

data class IOSTextAttribute (
    val style: TextStyle,
    val minLines: Int,
    val maxLines: Int,
    val softWrap: Boolean,
    val fontFamilyResolver: FontFamily.Resolver,
    val overflow: TextOverflow,
    val color: Color
) {}

private const val bigConstraintValue = (1 shl 18) - 1
private const val mediumConstraintValue = (1 shl 16) - 1
private const val smallConstraintValue = (1 shl 15) - 1
private const val tinyConstraintValue = (1 shl 13) - 1


/**
 * IOS平台的文本节点
 */
class IOSTextNode : PlatformTextNode {
    private val uiLabel = UILabel()
    private var textAttribute :IOSTextAttribute? = null
    private var content: String? = null
    private var layoutWidth = 0
    private var layoutHeight = 0
    //TODO: 后期调整成CGImage
    private var renderImageView: UIImageView? = null
    //TODO: 暂时用UIScreen方式获取, 后期改成Density
    private val scale = UIScreen.mainScreen.scale
    override fun updateLayoutRelatedArgs(
        style: TextStyle,
        minLines: Int,
        maxLines: Int,
        softWrap: Boolean,
        fontFamilyResolver: FontFamily.Resolver,
        overflow: TextOverflow,
        color: Color
    ): Boolean {
        textAttribute = IOSTextAttribute(
            style,
            minLines,
            maxLines,
            softWrap,
            fontFamilyResolver,
            overflow,
            color
        )
        uiLabel.numberOfLines = maxLines.toLong()
        applyPropertyToUILabel(content, textAttribute)
        return true
    }

    override fun updateText(text: String): Boolean {
        if (text == uiLabel.text) {
            return false
        }
        content = text
        applyPropertyToUILabel(content, textAttribute)
        return true
    }

    private fun applyPropertyToUILabel(content: String?, textAttribute: IOSTextAttribute?): Unit {
        content?.let { safeContent ->
            textAttribute?.let { safeTextAttribute ->
                val attributeString = IOSTextAttributeUtils.attributeStringFromTextAttributes(safeContent, safeTextAttribute)
                uiLabel.setAttributedText(attributeString)
            }
        }
    }

    override fun ContentDrawScope.draw() {
        // DO Nothing
    }

    override fun IntrinsicMeasureScope.maxIntrinsicHeight(
        measurable: IntrinsicMeasurable,
        width: Int
    ): Int {
        return layoutHeight;
    }

    override fun IntrinsicMeasureScope.maxIntrinsicWidth(
        measurable: IntrinsicMeasurable,
        height: Int
    ): Int {
        return layoutWidth;
    }

    override fun IntrinsicMeasureScope.minIntrinsicHeight(
        measurable: IntrinsicMeasurable,
        width: Int
    ): Int {
        return layoutHeight;
    }

    override fun IntrinsicMeasureScope.minIntrinsicWidth(
        measurable: IntrinsicMeasurable,
        height: Int
    ): Int {
        return layoutWidth;
    }

    private fun refreshUILabel(): Unit {
        uiLabel.setNeedsDisplay()
        uiLabel.layoutIfNeeded()
    }

    override fun MeasureScope.measure(
        measurable: Measurable,
        constraints: Constraints
    ): MeasureResult {
        uiLabel.sizeThatFits(CGSizeMake(constraints.maxWidth.toDouble() / density, constraints.maxHeight.toDouble() / density)).useContents {
            layoutWidth = (width * density).toInt()
            layoutHeight = (height * density).toInt()
        }
        refreshUILabel()
        val placeable = measurable.measure(
            Constraints.fixedCoerceHeightAndWidthForBits(
                layoutWidth,
                layoutHeight
            )
        )
        return layout(layoutWidth, layoutHeight) {
            placeable.placeRelative(0, 0)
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
    override fun renderTextImage(
        imageBitmap: ImageBitmap?,
        width: Int,
        height: Int
    ): Unit {
        renderImageView?.removeFromSuperview()
        val bitmap = imageBitmap?: return
        val textImage = bitmapToCGImage(bitmap.asSkiaBitmap())
        renderImageView = UIImageView(textImage)
        uiLabel.frame.useContents {
            val imageWidth = width.toDouble() / scale
            val imageHeight = height.toDouble() / scale
            val x = (size.width - imageWidth) / 2
            val y = (size.height - imageHeight) / 2
            renderImageView?.setFrame(CGRectMake(x, y, imageWidth, imageHeight))
        }
        renderImageView?.let {
            uiLabel.addSubview(it)
        }
        refreshUILabel()
    }
}
