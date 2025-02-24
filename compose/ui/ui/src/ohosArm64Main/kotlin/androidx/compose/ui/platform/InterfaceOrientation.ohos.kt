package androidx.compose.ui.platform

import androidx.compose.runtime.Immutable
import androidx.compose.runtime.InternalComposeApi


/**
 * InterfaceOrientation
 */
@InternalComposeApi
@Immutable
enum class InterfaceOrientation {
    Portrait,
    PortraitUpsideDown,
    LandscapeLeft,
    LandscapeRight
}