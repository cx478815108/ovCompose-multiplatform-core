package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.font.GenericFontFamily
import androidx.compose.ui.text.style.LineBreak
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextDirection
import androidx.compose.ui.text.style.TextOverflow
import kotlinx.cinterop.DoubleVar
import kotlinx.cinterop.cstr
import kotlinx.cinterop.pointed
import kotlinx.cinterop.reinterpret
import kotlinx.cinterop.useContents
import kotlinx.cinterop.value
import platform.CoreFoundation.CFAllocatorGetDefault
import platform.CoreFoundation.CFDictionaryGetValue
import platform.CoreFoundation.CFStringCreateWithCString
import platform.CoreFoundation.CFStringEncoding
import platform.CoreFoundation.CFStringFind
import platform.CoreFoundation.CFStringRef
import platform.CoreFoundation.kCFCompareAnchored
import platform.CoreFoundation.kCFCompareBackwards
import platform.CoreFoundation.kCFCompareCaseInsensitive
import platform.CoreFoundation.kCFNotFound
import platform.CoreFoundation.kCFStringEncodingUTF8
import platform.CoreGraphics.CGAffineTransformMake
import platform.CoreText.CTFontCopyTraits
import platform.CoreText.CTFontCreateWithName
import platform.CoreText.CTFontRef
import platform.Foundation.NSAttributedString
import platform.UIKit.NSFontAttributeName
import platform.UIKit.NSForegroundColorAttributeName
import platform.UIKit.NSKernAttributeName
import platform.UIKit.NSMutableParagraphStyle
import platform.UIKit.NSParagraphStyle
import platform.UIKit.NSParagraphStyleAttributeName
import platform.UIKit.NSStrokeColorAttributeName
import platform.UIKit.NSStrokeWidthAttributeName
import platform.UIKit.NSTextAlignmentLeft
import platform.UIKit.NSWritingDirection
import platform.UIKit.NSWritingDirectionAttributeName
import platform.UIKit.NSWritingDirectionEmbedding
import platform.UIKit.NSWritingDirectionLeftToRight
import platform.UIKit.NSWritingDirectionRightToLeft
import platform.UIKit.UIColor
import platform.UIKit.UIFont
import platform.UIKit.UIFontWeightBlack
import platform.UIKit.UIFontWeightBold
import platform.UIKit.UIFontWeightHeavy
import platform.UIKit.UIFontWeightLight
import platform.UIKit.UIFontWeightMedium
import platform.UIKit.UIFontWeightRegular
import platform.UIKit.UIFontWeightSemibold
import platform.UIKit.UIFontWeightThin
import platform.UIKit.UIFontWeightTrait
import platform.UIKit.UIFontWeightUltraLight
import platform.posix.tanf
import platform.Foundation.create
import platform.UIKit.NSLineBreakByClipping
import platform.UIKit.NSLineBreakByTruncatingHead
import platform.UIKit.NSLineBreakByTruncatingTail
import platform.UIKit.NSLineBreakByWordWrapping
import platform.UIKit.NSStrikethroughStyleAttributeName
import platform.UIKit.NSTextAlignmentCenter
import platform.UIKit.NSTextAlignmentJustified
import platform.UIKit.NSTextAlignmentRight
import platform.UIKit.NSUnderlineStyleAttributeName
import platform.UIKit.NSUnderlineStyleSingle

class IOSTextAttributeUtils {
    companion object {
        private const val DEFAULT_FONT_SIZE: Double = 12.0
        private fun systemWeightFromKotlinWeight(fontWeight: FontWeight): Double {
            return when {
                fontWeight.weight <= FontWeight.Thin.weight -> UIFontWeightThin
                fontWeight.weight <= FontWeight.ExtraLight.weight -> UIFontWeightUltraLight
                fontWeight.weight <= FontWeight.Light.weight -> UIFontWeightLight
                fontWeight.weight <= FontWeight.Normal.weight -> UIFontWeightRegular
                fontWeight.weight <= FontWeight.Medium.weight -> UIFontWeightMedium
                fontWeight.weight <= FontWeight.SemiBold.weight -> UIFontWeightSemibold
                fontWeight.weight <= FontWeight.Bold.weight -> UIFontWeightBold
                fontWeight.weight <= FontWeight.ExtraBold.weight -> UIFontWeightHeavy
                else -> UIFontWeightBlack
            }
        }

        private fun weightOfFont(font: UIFont): Double {
            val weightSuffixes: Array<String> = arrayOf(
                "normal",
                "ultralight",
                "thin",
                "light",
                "regular",
                "medium",
                "semibold",
                "demibold",
                "extrabold",
                "ultrabold",
                "bold",
                "heavy",
                "black"
            )
            val fontWeights = doubleArrayOf(
                UIFontWeightRegular,
                UIFontWeightUltraLight,
                UIFontWeightThin,
                UIFontWeightLight,
                UIFontWeightRegular,
                UIFontWeightMedium,
                UIFontWeightSemibold,
                UIFontWeightSemibold,
                UIFontWeightHeavy,
                UIFontWeightHeavy,
                UIFontWeightBold,
                UIFontWeightHeavy,
                UIFontWeightBlack
            )
            val fontName = font.fontName
            var i = 0
            weightSuffixes.forEach { suffix ->
                val options = kCFCompareCaseInsensitive or kCFCompareAnchored or kCFCompareBackwards
                val result = CFStringFind(fontName.toCFStringRef(), suffix.toCFStringRef(), options)

                if (result.useContents { location } != kCFNotFound) {
                    return fontWeights[i]
                }
                i++
            }
            val traits = CTFontCopyTraits(font.CTFontRef())

            val result = CFDictionaryGetValue(traits, UIFontWeightTrait?.cstr)
            val convertedDouble = result?.reinterpret<DoubleVar>()?.pointed?.value
            return convertedDouble ?: 0.0
        }

        //style 0:normal 1:bold 2:italic 3:boldItalic 4.default
        fun fontWithStyleAndSize(originFont: UIFont, fontStyle: FontStyle?, fontSize: Double): UIFont {
            return when (fontStyle) {
                FontStyle.Normal -> originFont.fontWithSize(fontSize)
                FontStyle.Italic -> {
                    val matrix = CGAffineTransformMake(
                        1.0,
                        0.0,
                        tanf((15 * kotlin.math.PI / 180).toFloat()).toDouble(),
                        1.0,
                        0.0,
                        0.0
                    )
                    val descriptor = originFont.fontDescriptor.fontDescriptorWithMatrix(matrix)
                    UIFont.fontWithDescriptor(descriptor = descriptor, size = fontSize)
                }
                else -> originFont.fontWithSize(fontSize)
            }
        }

        fun fontFromTextAttribute(
            fontSize: Double,
            fontFamily: String?,
            fontWeight: FontWeight?,
            fontStyle: FontStyle?
        ): UIFont {
            var font: UIFont? = null
            if (!fontFamily.isNullOrEmpty()) {
                var finalFontName = ""
                var closestWeight: Double = Double.POSITIVE_INFINITY
                val fontNames = UIFont.fontNamesForFamilyName(fontFamily)
                if (fontWeight != null) {
                    val fontW = systemWeightFromKotlinWeight(fontWeight)
                    for (name in fontNames) {
                        //TODO: ginsengguan
                        val match =
                            UIFont.fontWithName(fontName = name as String, size = fontW) ?: continue
                        val testWeight = weightOfFont(match)
                        if (kotlin.math.abs(testWeight - fontWeight.weight.toDouble()) < kotlin.math.abs(closestWeight - fontW)) {
                            finalFontName = name
                            closestWeight = testWeight
                        }
                    }
                } else {
                    finalFontName = if (!fontNames.isNullOrEmpty())  fontNames.first() as String  else ""
                }
                if (finalFontName.isNotEmpty()) {
                    font = UIFont.fontWithName(fontName = finalFontName, size = fontSize)
                } else {
//                    if (available(iOS 13.0, *) && fontFamily.contains("monospace", ignoreCase = true)) {
//                        font = UIFont.monospacedSystemFontOfSize(fontSize = fontSize, weight = UIFontWeightRegular)
//                    }
                }
            }
            val finalFontWeight = if (fontWeight != null && fontWeight.weight.toDouble() > Double.MIN_VALUE) {
                systemWeightFromKotlinWeight(fontWeight!!)
            } else {
                UIFontWeightRegular
            }
            font = font ?: UIFont.systemFontOfSize(
                fontSize = DEFAULT_FONT_SIZE,
                weight = finalFontWeight
            )
            return fontWithStyleAndSize(font, fontStyle, fontSize)
        }

        //暂时只处理普通文本, text的padding和ellipsize,lineHeight暂不处理
        fun attributeStringFromTextAttributes(
            content: String,
            textAttribute: IOSTextAttribute
        ): NSAttributedString {
            if (content.isEmpty()) {
                return NSAttributedString()
            }

            val fontWeight = textAttribute.style.fontWeight
            val fontSize = textAttribute.style.fontSize.value.toDouble();
            val fontStyle = textAttribute.style.fontStyle

            val fontFamily = when(textAttribute.style.fontFamily) {
                is GenericFontFamily -> {
                    (textAttribute.style.fontFamily as GenericFontFamily).name
                }
                else -> ""
            }

            val letterSpace = textAttribute.style.letterSpacing.value.toDouble()
            val textDecoration = textAttribute.style.textDecoration
            // 转换成iOS的Font
            val textFont = fontFromTextAttribute(
                fontSize,
                fontFamily,
                fontWeight,
                fontStyle
            )
            val textStyle = paragraphStyleFromTextAttributes(textAttribute)
            val textColor = textAttribute.color.toUIColor()

            val writingDirection = textWritingDirectionFromTextAttributes(textAttribute.style.textDirection)
            // TODO: 待补充
            val strokeWidth = 0.0
            val strokeColor = null
            val attributes = attributeStringDictionaryFromTextAttributes(
                textColor,
                textFont,
                textStyle,
                strokeWidth,
                strokeColor,
                letterSpace,
                textDecoration,
                writingDirection
            )
            return NSAttributedString.create(string = content, attributes = attributes)
        }

        fun attributeStringDictionaryFromTextAttributes(
            textColor: UIColor,
            textFont: UIFont,
            textStyle: NSParagraphStyle,
            strokeWidth: Double,
            strokeColor: UIColor?,
            letterSpace: Double,
            textDecoration: TextDecoration?,
            writingDirection: Long
        ): MutableMap<kotlin.Any?, *> {
            val result: MutableMap<kotlin.Any?, Any> = mutableMapOf(
                NSFontAttributeName to textFont,
                NSParagraphStyleAttributeName to textStyle,
                NSWritingDirectionAttributeName to listOf(writingDirection or NSWritingDirectionEmbedding),
                NSForegroundColorAttributeName to textColor
            )

            if (strokeWidth > 0) {
                val finalStrokeWidth = (strokeWidth / textFont.pointSize) * -100
                val finalStrokeColor = strokeColor ?: UIColor.blackColor
                result.set(key = NSStrokeWidthAttributeName, finalStrokeWidth)
                result.set(key = NSStrokeColorAttributeName, finalStrokeColor)
            }

            if (letterSpace > 0) {
                result.set(key = NSKernAttributeName, letterSpace)
            }

            when(textDecoration) {
                TextDecoration.Underline -> result.set(key = NSUnderlineStyleAttributeName, NSUnderlineStyleSingle)
                TextDecoration.LineThrough -> result.set(key = NSStrikethroughStyleAttributeName, NSUnderlineStyleSingle)
                else -> {}
            }

            return result
        }

        //TODO: RTL未适配
        private fun paragraphStyleFromTextAttributes(textAttribute: IOSTextAttribute): NSParagraphStyle {
            val paragraphStyle = NSMutableParagraphStyle()
            val alignment = when(textAttribute.style.textAlign) {
                TextAlign.Left -> NSTextAlignmentLeft
                TextAlign.Center -> NSTextAlignmentCenter
                TextAlign.Right -> NSTextAlignmentRight
                TextAlign.Justify -> NSTextAlignmentJustified
                else -> NSTextAlignmentLeft
            }
            paragraphStyle.setAlignment(alignment)

            val lineHeight =  textAttribute.style.lineHeight.value.toDouble()
            if (lineHeight > Double.MIN_VALUE) {
                paragraphStyle.setMaximumLineHeight(lineHeight)
                paragraphStyle.setMinimumLineHeight(lineHeight)
            }

            // TODO: LineBreak overflow maxLines 和 iOS的可能对不齐
//            val lineBreak =  when(textAttribute.style.lineBreak) {
//                LineBreak.Heading -> NSLineBreakByTruncatingHead
//                LineBreak.Simple -> NSLineBreakByClipping
//                LineBreak.Unspecified -> NSLineBreakByWordWrapping
//                else -> NSLineBreakByWordWrapping
//            }

            val overflow = when(textAttribute.overflow) {
                TextOverflow.Clip -> NSLineBreakByClipping
                TextOverflow.Ellipsis -> NSLineBreakByTruncatingTail
//                TextOverflow.Visible ->
                else ->  NSLineBreakByTruncatingTail
            }

            paragraphStyle.setLineBreakMode(overflow)
            return paragraphStyle
        }

        // TODO: contentOrLtr 等未对齐
        private fun textWritingDirectionFromTextAttributes(writingDirection: TextDirection): NSWritingDirection {
            return when (writingDirection) {
                TextDirection.Ltr -> NSWritingDirectionLeftToRight
                TextDirection.Rtl -> NSWritingDirectionRightToLeft
                else -> NSWritingDirectionLeftToRight
            }
        }
    }
}

fun String.toCFStringRef(encoding: CFStringEncoding = kCFStringEncodingUTF8): CFStringRef? {
    return CFStringCreateWithCString(CFAllocatorGetDefault(), this, encoding)
}

fun UIFont.CTFontRef(): CTFontRef? {
    // TODO: ginsengguan 不太确定 pointSize和matrix 是否OK
    return CTFontCreateWithName(
        name = this.fontName.toCFStringRef(),
        size = this.pointSize,
        matrix = null
    )
}
