package androidx.compose.ui.platform

import androidx.compose.runtime.compositionLocalOf
import androidx.compose.ui.unit.dp


/**
 * Composition local for height that is overlapped with keyboard over Compose view.
 */
val LocalKeyboardOverlapHeight = compositionLocalOf { 0.dp }
