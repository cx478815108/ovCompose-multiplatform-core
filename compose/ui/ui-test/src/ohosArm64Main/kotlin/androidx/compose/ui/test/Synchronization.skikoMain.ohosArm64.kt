package androidx.compose.ui.test

/**
 * Runs the given action on the UI thread.
 *
 * This method is blocking until the action is complete.
 */
internal actual fun <T> runOnUiThread(action: () -> T): T {
    TODO("Not yet implemented")
}

/**
 * Returns if the call is made on the main thread.
 */
internal actual fun isOnUiThread(): Boolean {
    TODO("Not yet implemented")
}

/**
 * Blocks the calling thread for the given number of milliseconds.
 *
 * On targets that don't support this, should throw an [UnsupportedOperationException].
 */
internal actual fun sleep(timeMillis: Long) {
    TODO("Not yet implemented")
}