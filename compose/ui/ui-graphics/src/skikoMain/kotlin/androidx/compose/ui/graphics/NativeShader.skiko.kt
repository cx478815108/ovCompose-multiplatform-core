package androidx.compose.ui.graphics

import androidx.compose.runtime.EnableIosRenderLayer
import androidx.compose.runtime.EnableIosRenderLayerV2
import androidx.compose.ui.geometry.Offset

class PlatformShader(
    val skiaShader: org.jetbrains.skia.Shader? = null,
    val nativeShader: Any? = null
)

interface NativeShaderFactory {

    fun makeLinearGradientShader(
        from: Offset,
        to: Offset,
        colors: List<Color>,
        colorStops: List<Float>?,
        tileMode: TileMode
    ) : Any

    fun makeRadialGradientShader(
        center: Offset,
        radius: Float,
        colors: List<Color>,
        colorStops: List<Float>?,
        tileMode: TileMode
    ) : Any

    fun makeSweepGradientShader(
        center: Offset,
        colors: List<Color>,
        colorStops: List<Float>?
    ) : Any

    fun makeImageShader(
        image: ImageBitmap,
        tileModeX: TileMode,
        tileModeY: TileMode
    ) : Any
}

internal var factory: NativeShaderFactory? = null

internal var nativeShaderFactoryImpl : NativeShaderFactory? = null

fun setNativeShaderFactory(factory: NativeShaderFactory) {
    nativeShaderFactoryImpl = factory
}

internal fun NativeShaderFactory() : NativeShaderFactory {
    return nativeShaderFactoryImpl ?: throw RuntimeException("未注入 NativeShaderFactory 实现")
}

private var nativePaintFactory: (() -> Paint)? = null

fun setPaintFactory(factory: () -> Paint) {
    nativePaintFactory = factory
}

internal fun PlatfromNativePaint() : Paint? {
    return if (EnableIosRenderLayer || EnableIosRenderLayerV2) {
        nativePaintFactory?.invoke() ?: throw RuntimeException("Native 侧未注入对应的 Paint 实现")
    } else {
        null
    }
}