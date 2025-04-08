package androidx.compose.ui.platform

import androidx.compose.ui.text.input.PlatformTextInputService
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.dp

/**
 * PlatformContextImpl
 *
 * @author gavinbaoliu
 * @since 2024/5/14
 */
internal class PlatformContextImpl(
    override val windowInfo: WindowInfo,
    override val textInputService: PlatformTextInputService,
    override val textToolbar: TextToolbar,
    override val semanticsOwnerListener: PlatformContext.SemanticsOwnerListener?,
    densityProvider: () -> Density,
) : PlatformContext by PlatformContext.Empty {

    override val viewConfiguration = object : ViewConfiguration by super.viewConfiguration {

        override val maximumFlingVelocity: Float
            get() = with(densityProvider()) { MAXIMUM_FLING_VELOCITY.toPx() }
    }

    companion object {
        // android.view.ViewConfiguration#MAXIMUM_FLING_VELOCITY = 8000dp.
        // 参考iOS fling体验， 低初速度，低摩擦力
        private val MAXIMUM_FLING_VELOCITY = 5000.dp
    }
}