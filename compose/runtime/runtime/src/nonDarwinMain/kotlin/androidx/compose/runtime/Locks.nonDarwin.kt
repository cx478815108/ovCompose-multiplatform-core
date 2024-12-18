package androidx.compose.runtime

import kotlinx.atomicfu.locks.SynchronizedObject

// region Tencent Code
actual typealias Lock = SynchronizedObject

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
