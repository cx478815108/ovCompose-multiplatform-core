package androidx.compose.ui.test

import androidx.compose.ui.input.key.Key
import androidx.compose.ui.input.key.KeyEvent
import androidx.compose.ui.input.key.KeyEventType

/**
 * The [KeyEvent] is usually created by the system. This function creates an instance of
 * [KeyEvent] that can be used in tests.
 */
internal actual fun keyEvent(
    key: Key,
    keyEventType: KeyEventType,
    modifiers: Int
): KeyEvent {
    TODO("Not yet implemented")
}

internal actual fun Int.updatedKeyboardModifiers(
    key: Key,
    down: Boolean
): Int {
    TODO("Not yet implemented")
}