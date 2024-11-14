package androidx.compose.ui.test

/**
 * Replacement of jvm only kotlin.assert(value, {message}) in commonMain sourceSet.
 */
internal actual inline fun commonAssert(value: Boolean, lazyMessage: () -> Any) {
    TODO("Not yet implemented")
}