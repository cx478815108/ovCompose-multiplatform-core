package androidx.compose.ui.platform

import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.Paint
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.layout.IntrinsicMeasurable
import androidx.compose.ui.layout.IntrinsicMeasureScope
import androidx.compose.ui.layout.Measurable
import androidx.compose.ui.layout.MeasureResult
import androidx.compose.ui.layout.MeasureScope
import androidx.compose.ui.platform.v2.IOSNativeCanvas
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Constraints
import kotlinx.cinterop.useContents
import platform.CoreGraphics.CGSizeMake
import platform.QuartzCore.CALayer
import platform.UIKit.UIImage
import platform.UIKit.UIImageView
import platform.UIKit.UILabel
import platform.UIKit.UIScreen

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
    companion object {
        private val paint = Paint()
    }
    override fun needRedrawText(nativeCanvas: androidx.compose.ui.graphics.Canvas,
                                paragraphHashKey: Int): Boolean {
        if (nativeCanvas is IOSNativeCanvas) {
            return nativeCanvas.needRedrawImageWithHashCode(paragraphHashKey)
        }
        return false
    }

    // width, height暂时保留
    override fun renderTextImage(
        imageBitmap: ImageBitmap?,
        width: Int,
        height: Int,
        nativeCanvas: androidx.compose.ui.graphics.Canvas
    ) {
        imageBitmap?.let {
            nativeCanvas.drawImage(it, Offset.Zero, paint)
        }
    }
}
