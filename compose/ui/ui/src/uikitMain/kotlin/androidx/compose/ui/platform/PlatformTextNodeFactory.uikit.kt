package androidx.compose.ui.platform

import androidx.compose.runtime.EnableIosRenderLayer

actual class PlatformTextNodeFactory {
    actual companion object {
        actual val instance: PlatformTextNodeFactory = PlatformTextNodeFactory()
    }

    /**
     * 返回[IOSTextNode]代理文本测量、绘制、更新的操作
     */
    actual fun createPlatformDelegateTextNode(): PlatformTextNode? = if (EnableIosRenderLayer) {
        IOSTextNode()
    } else {
        null
    }
}