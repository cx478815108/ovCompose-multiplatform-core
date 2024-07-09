package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.layout.IntrinsicMeasurable
import androidx.compose.ui.layout.IntrinsicMeasureScope
import androidx.compose.ui.layout.Measurable
import androidx.compose.ui.layout.MeasureResult
import androidx.compose.ui.layout.MeasureScope
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Constraints
import kotlinx.cinterop.addressOf
import kotlinx.cinterop.pin
import kotlinx.cinterop.toCValues
import kotlinx.cinterop.useContents
import kotlinx.cinterop.usePinned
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
import platform.CoreGraphics.CGContextRelease
import platform.CoreGraphics.CGContextScaleCTM
import platform.CoreGraphics.CGContextSetBlendMode
import platform.CoreGraphics.CGContextTranslateCTM
import platform.CoreGraphics.CGDataProviderCreateWithData
import platform.CoreGraphics.CGImageAlphaInfo
import platform.CoreGraphics.CGImageCreate
import platform.CoreGraphics.CGImageRef
import platform.CoreGraphics.CGImageRelease
import platform.CoreGraphics.CGRectMake
import platform.CoreGraphics.CGSize
import platform.CoreGraphics.CGSizeMake
import platform.CoreGraphics.kCGBitmapByteOrder32Big
import platform.UIKit.UIGraphicsBeginImageContext
import platform.UIKit.UIGraphicsEndImageContext
import platform.UIKit.UIGraphicsGetCurrentContext
import platform.UIKit.UIGraphicsGetImageFromCurrentImageContext
import platform.UIKit.UILabel
import platform.posix.memcpy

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
        uiLabel.setTextColor(color.toUIColor())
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
    override fun updateImage(image: ImageBitmap): Unit {
        val imageRef = imageBitmapToCGImage(image)
        uiLabel.layer.contents = imageRef
    }

    fun imageBitmapToCGImage(imageBitmap: ImageBitmap): CGImageRef? {
        val width = imageBitmap.width
        val height = imageBitmap.height
        val colorSpace = CGColorSpaceCreateDeviceRGB()
        val bitmapInfo = kCGBitmapByteOrder32Big
        val pixelBuffer = IntArray(4* width * height)
        imageBitmap.readPixels(pixelBuffer)

        val providerRef = CGDataProviderCreateWithData(null, pixelBuffer.toCValues(),
            (4 * width * height).toULong(),
            null)
        val imageRef = CGImageCreate(
            width.toULong(), height.toULong(),
            8u, 32u, width.toULong() * 4u, colorSpace,
            bitmapInfo,
            providerRef, null, true, CGColorRenderingIntent.kCGRenderingIntentDefault
        )

        UIGraphicsBeginImageContext(CGSizeMake(width.toDouble(), height.toDouble()))
        val cgContext = UIGraphicsGetCurrentContext()
        CGContextTranslateCTM(cgContext, 0.0, height.toDouble())
        CGContextScaleCTM(cgContext, 1.0, -1.0)
        CGContextSetBlendMode(cgContext, CGBlendMode.kCGBlendModeCopy)
        CGContextDrawImage(cgContext, CGRectMake(0.0, 0.0, width.toDouble(), height.toDouble()), imageRef)

        val image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        CFRelease(providerRef)
        CGImageRelease(imageRef)
        CGColorSpaceRelease(colorSpace)
        return image?.CGImage
    }
}
