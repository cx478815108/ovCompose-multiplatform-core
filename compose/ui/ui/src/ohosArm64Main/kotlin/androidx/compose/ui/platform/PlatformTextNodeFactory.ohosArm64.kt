package androidx.compose.ui.platform

actual class PlatformTextNodeFactory {

    actual fun createPlatformDelegateTextNode(): PlatformTextNode? = null

    actual companion object {
        actual val instance: PlatformTextNodeFactory = PlatformTextNodeFactory()
    }
}