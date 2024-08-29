package androidx.compose.ui.window

import androidx.compose.ui.ExperimentalComposeUiApi
import androidx.compose.ui.Modifier
import androidx.compose.ui.input.pointer.InteropViewCatchPointerModifier

/**
 * Translation: To experiment with achieving a more seamless interoperability with iOS,
 * but currently not in use.
 */
@ExperimentalComposeUiApi
internal fun Modifier.pointerInteropFilter(): Modifier {
    val filter = InteropViewCatchPointerModifier()
    filter.onTouchEvent = { _ ->
        true
    }
    return this.then(filter)
}