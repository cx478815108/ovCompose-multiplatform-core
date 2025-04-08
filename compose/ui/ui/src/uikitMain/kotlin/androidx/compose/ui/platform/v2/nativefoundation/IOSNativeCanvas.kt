package androidx.compose.ui.platform.v2.nativefoundation

import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.RenderEffect
import platform.QuartzCore.CALayer
import platform.UIKit.UIView

interface IOSNativeCanvas : Canvas {

    fun onPreDraw()

    fun drawLayer(layer: CALayer)

    fun drawLayerWithNativeCanvas(nativeCanvas: IOSNativeCanvas)

    fun onPostDraw()

    fun clipRoundRect(rect: RoundRect)

    fun applyTransformMatrix(
        rotationX: Float,
        rotationY: Float,
        rotationZ: Float,
        scaleX: Float,
        scaleY: Float,
        translationX: Float,
        translationY: Float,
        m34Transform: Double
    )

    fun drawParagraphImage(image: ImageBitmap, width: Int, height: Int, paragraphHashCode: Int)

    fun needRedrawImageWithHashCode(paragraphHashCode: Int, width: Int, height: Int): Boolean

    fun asyncDrawIntoCanvas(globalTask: () -> Long, paragraphHashCode: Int, width: Int, height: Int)

    fun imageFromImageBitmap(paragraphHashCode: Int, imageBitmap: ImageBitmap) : Long

    fun applyRenderEffect(renderEffect: RenderEffect?)

    fun clearClip()
}