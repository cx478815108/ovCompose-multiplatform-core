package androidx.compose.ui.window

import androidx.compose.ui.ExperimentalComposeUiApi
import androidx.compose.ui.Modifier
import androidx.compose.ui.input.pointer.InteropViewCatchPointerModifier
import androidx.compose.ui.uikit.utils.TMMCMPUIViewShouldConsumeEvent
import platform.UIKit.UIView

/**
 * Translation: To experiment with achieving a more seamless interoperability with iOS,
 * but currently not in use.
 */
@ExperimentalComposeUiApi
internal fun Modifier.pointerInteropFilter(wrappingView:UIView): Modifier {
    val filter = InteropViewCatchPointerModifier()
    filter.onTouchEvent = { nativeEvent ->
        TMMCMPUIViewShouldConsumeEvent(nativeEvent, wrappingView)
    }
    return this.then(filter)
}