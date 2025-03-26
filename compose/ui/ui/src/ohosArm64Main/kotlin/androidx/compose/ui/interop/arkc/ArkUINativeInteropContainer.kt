package androidx.compose.ui.interop.arkc

import androidx.compose.ui.Modifier
import androidx.compose.ui.node.InteropContainer
import androidx.compose.ui.node.TrackInteropModifierElement
import androidx.compose.ui.node.TrackInteropModifierNode
import androidx.compose.ui.node.countInteropComponentsBefore

class ArkUINativeInteropContainer : ArkUINativeView(), InteropContainer<ArkUINativeView> {

    override var rootModifier: TrackInteropModifierNode<ArkUINativeView>? = null

    override val interopViews = mutableSetOf<ArkUINativeView>()

    override fun addInteropView(nativeView: ArkUINativeView) {
        val index = countInteropComponentsBefore(nativeView)
        interopViews.add(nativeView)
        insertChildAt(nativeView, index)
    }

    override fun removeInteropView(nativeView: ArkUINativeView) {
        removeChild(nativeView)
        interopViews.remove(nativeView)
    }
}

internal fun Modifier.trackArkUINativeInterop(view: ArkUINativeView): Modifier =
    this then TrackInteropModifierElement(nativeView = view)