package androidx.compose.ui.text

import androidx.compose.ui.graphics.Canvas
import org.jetbrains.skia.Point
import platform.UIKit.UIColor

interface IOSNativeParagraph {

    fun measureAndLayoutText(
        text: String,
        maxWidth: Float,
        maxHeight: Float,
        fontSize: Int
    ): Point

    fun paint(canvas: Canvas, color: ULong)
}

// IOS的Factory
var iOSNativeParagraphFactory: (() -> IOSNativeParagraph)? = null