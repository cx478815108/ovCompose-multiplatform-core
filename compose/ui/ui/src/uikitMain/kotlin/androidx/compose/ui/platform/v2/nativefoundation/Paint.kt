package androidx.compose.ui.platform.v2.nativefoundation

import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.FilterQuality
import androidx.compose.ui.graphics.Paint
import androidx.compose.ui.graphics.PaintingStyle
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.uikit.utils.TMMComposeNativePaint
import androidx.compose.ui.uikit.utils.TMMNativeDrawBlendMode
import androidx.compose.ui.uikit.utils.TMMNativeDrawFilterQuality
import androidx.compose.ui.uikit.utils.TMMNativeDrawPaintingStyle
import androidx.compose.ui.uikit.utils.TMMNativeDrawStrokeCap
import androidx.compose.ui.uikit.utils.TMMNativeDrawStrokeJoin

private inline fun PaintingStyle.asNativePaintStyle(): TMMNativeDrawPaintingStyle {
    return when (this) {
        PaintingStyle.Fill -> TMMNativeDrawPaintingStyle.TMMNativeDrawPaintingStyleFill
        PaintingStyle.Stroke -> TMMNativeDrawPaintingStyle.TMMNativeDrawPaintingStyleStroke
        else -> throw RuntimeException("暂不支持")
    }
}

private inline fun StrokeCap.asNativeStrokeCap(): TMMNativeDrawStrokeCap {
    return when (this) {
        StrokeCap.Butt -> TMMNativeDrawStrokeCap.TMMNativeDrawStrokeCapButt
        StrokeCap.Round -> TMMNativeDrawStrokeCap.TMMNativeDrawStrokeCapRound
        StrokeCap.Square -> TMMNativeDrawStrokeCap.TMMNativeDrawStrokeCapSquare
        else -> throw RuntimeException("暂不支持")
    }
}

private inline fun StrokeJoin.asNativeStrokeJoin(): TMMNativeDrawStrokeJoin {
    return when (this) {
        StrokeJoin.Bevel -> TMMNativeDrawStrokeJoin.TMMNativeDrawStrokeJoinBevel
        StrokeJoin.Miter -> TMMNativeDrawStrokeJoin.TMMNativeDrawStrokeJoinMiter
        StrokeJoin.Round -> TMMNativeDrawStrokeJoin.TMMNativeDrawStrokeJoinRound
        else -> throw RuntimeException("暂不支持")
    }
}

private inline fun FilterQuality.asNativeFilterQuality(): TMMNativeDrawFilterQuality {
    return when (this) {
        FilterQuality.Low -> TMMNativeDrawFilterQuality.TMMNativeDrawFilterQualityLow
        FilterQuality.High -> TMMNativeDrawFilterQuality.TMMNativeDrawFilterQualityHigh
        FilterQuality.Medium -> TMMNativeDrawFilterQuality.TMMNativeDrawFilterQualityMedium
        FilterQuality.None -> TMMNativeDrawFilterQuality.TMMNativeDrawFilterQualityNone
        else -> throw RuntimeException("暂不支持")
    }
}

internal fun BlendMode.asNativeBlendMode(): TMMNativeDrawBlendMode {
    return when (this) {
        BlendMode.Xor -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeXor
        BlendMode.Src -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeSrc
        BlendMode.SrcOver -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeSrcOver
        BlendMode.DstOver -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeDstOver
        BlendMode.Clear -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeClear
        BlendMode.Color -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeColor
        BlendMode.Plus -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModePlus
        BlendMode.Dst -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeDst
        BlendMode.DstIn -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeDstIn
        BlendMode.DstAtop -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeDstAtop
        BlendMode.Screen -> TMMNativeDrawBlendMode.TMMNativeDrawBlendModeScreen
        else -> throw RuntimeException("")
    }
}

internal inline fun TMMComposeNativePaint.sync(paint: Paint) {
    alpha = paint.alpha
    colorValue = paint.color.value
    strokeWidth = paint.strokeWidth
    blendMode = paint.blendMode.asNativeBlendMode()
    style = paint.style.asNativePaintStyle()
    strokeCap = paint.strokeCap.asNativeStrokeCap()
    strokeJoin = paint.strokeJoin.asNativeStrokeJoin()
    filterQuality = paint.filterQuality.asNativeFilterQuality()
    strokeMiterLimit = paint.strokeMiterLimit
    shader = paint.shader?.nativeShader
//    pathEffect = paint.pathEffect
}