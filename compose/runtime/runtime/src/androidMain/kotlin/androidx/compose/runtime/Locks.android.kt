package androidx.compose.runtime

// region Tencent Code
actual typealias Lock = Any

actual fun platformSynchronizedObject(): Lock {
    return Lock()
}

actual fun platformReentrantLockObject(): Lock {
    return Lock()
}

actual inline fun <R> synchronized(lock: Lock, block: () -> R): R {
    return kotlinx.atomicfu.locks.synchronized(lock, block)
}
// endregion
