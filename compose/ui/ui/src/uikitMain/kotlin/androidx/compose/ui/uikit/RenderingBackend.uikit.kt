package androidx.compose.ui.uikit

import androidx.compose.runtime.staticCompositionLocalOf

enum class RenderBackend {
    Skia,
    UIView
}

val LocalRenderBackend = staticCompositionLocalOf { RenderBackend.Skia }
