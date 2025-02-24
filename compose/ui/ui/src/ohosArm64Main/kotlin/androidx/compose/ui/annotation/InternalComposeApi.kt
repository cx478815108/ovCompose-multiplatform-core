package androidx.compose.ui.annotation

/**
 * InternalComposeApi, marked API can only be used by the compose module.
 *
 * @author gavinbaoliu
 * @since 2024/12/3
 */
@RequiresOptIn(
    level = RequiresOptIn.Level.ERROR,
    message = "This API is internal and can only be used by the compose module."
)
@Target(AnnotationTarget.FUNCTION)
@Retention(AnnotationRetention.BINARY)
internal annotation class InternalComposeApi