package androidx.compose.ui.platform

import androidx.compose.runtime.compositionLocalOf
import androidx.compose.ui.unit.dp

/**
 * Offset value of focused component to avoid keyboard
 */
val LocalKeyboardAvoidFocusOffset = compositionLocalOf { 0.dp }