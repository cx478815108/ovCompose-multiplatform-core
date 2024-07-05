package androidx.compose.ui.platform

expect class PlatformTextNodeFactory {

    companion object {
        val instance: PlatformTextNodeFactory
    }

    fun createPlatformDelegateTextNode(): PlatformTextNode?
}