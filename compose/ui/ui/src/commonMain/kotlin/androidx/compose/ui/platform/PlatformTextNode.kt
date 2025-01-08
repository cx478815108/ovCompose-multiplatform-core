package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.ImageBitmap

/** 文本平台的代理节点，用于替代Skiko的文本测量、渲染等逻辑 */
interface PlatformTextNode {
    /** 查询是否需要渲染Text */
    fun needRedrawText(
        nativeCanvas: Canvas,
        paragraphHashKey: Int,
        width: Int,
        height: Int,
    ): Boolean

    /** bitmap渲染成Text */
    fun renderTextImage(
        imageBitmap: ImageBitmap?,
        width: Int,
        height: Int,
        paragraphHashCode: Int,
        nativeCanvas: Canvas
    )

    fun imageFromImageBitmap(nativeCanvas: Canvas, paragraphHashCode: Int, imageBitmap: ImageBitmap) : Long

    fun asyncDrawIntoCanvas(nativeCanvas: Canvas, asyncTask: () -> Long, paragraphHashCode: Int, width: Int, height: Int)
}