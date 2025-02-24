package androidx.compose.ui.platform

import androidx.compose.ui.unit.IntSize

/**
 * PlatformWindowContext
 *
 * @author gavinbaoliu
 * @since 2024/5/14
 */
internal class PlatformWindowContext {
    private val _windowInfo = WindowInfoImpl()
    val windowInfo: WindowInfo get() = _windowInfo

    fun setWindowFocused(focused: Boolean) {
        _windowInfo.isWindowFocused = focused
    }

    fun setContainerSize(size: IntSize) {
        if (_windowInfo.containerSize != size) {
            _windowInfo.containerSize = size
        }
    }
}