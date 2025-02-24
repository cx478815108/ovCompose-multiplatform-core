package androidx.compose.export.annotation

/**
 * InternalExportApi, marked API can only be exported as a native function.
 *
 * @author gavinbaoliu
 * @since 2024/12/3
 */
@RequiresOptIn(
    level = RequiresOptIn.Level.ERROR,
    message = "This API can only be exported as a native function."
)
@Target(AnnotationTarget.FUNCTION)
@Retention(AnnotationRetention.BINARY)
internal annotation class InternalExportApi
