package androidx.compose.ui.platform

import androidx.compose.runtime.InternalComposeApi
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.arkui.ArkUIViewController
import androidx.lifecycle.LifecycleOwner
import platform.ohos.napi_env

/**
 * The CompositionLocal containing the current [napi_env].
 */
val LocalNapiEnv = staticCompositionLocalOf<napi_env> {
    noLocalProvidedFor("LocalNapiEnv")
}

/**
 * The CompositionLocal containing the current [Context].
 */
val LocalContext = staticCompositionLocalOf<Context> {
    noLocalProvidedFor("LocalContext")
}

/**
 * The CompositionLocal containing the current [UIContext].
 */
val LocalUIContext = staticCompositionLocalOf<UIContext> {
    noLocalProvidedFor("LocalUIContext")
}

/**
 * The CompositionLocal containing the current [ArkUIViewController].
 */
val LocalArkUIViewController = staticCompositionLocalOf<ArkUIViewController> {
    noLocalProvidedFor("LocalArkUIViewController")
}

/**
 * The CompositionLocal containing the current [LifecycleOwner].
 */
val LocalLifecycleOwner = staticCompositionLocalOf<LifecycleOwner> {
    noLocalProvidedFor("LocalLifecycleOwner")
}

/**
 * The CompositionLocal containing the current [LocalInterfaceOrientation].
 */
@InternalComposeApi
val LocalInterfaceOrientation = staticCompositionLocalOf { InterfaceOrientation.Portrait }

private fun noLocalProvidedFor(name: String): Nothing {
    error("CompositionLocal $name not present")
}