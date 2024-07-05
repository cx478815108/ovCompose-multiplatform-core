package androidx.compose.ui.platform

actual class PlatformTextNodeFactory {
    actual companion object {
        actual val instance: PlatformTextNodeFactory = PlatformTextNodeFactory()

    }

    actual fun createPlatformDelegateTextNode(): PlatformTextNode? = null
}