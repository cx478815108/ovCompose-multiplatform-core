package androidx.compose.runtime

import platform.Foundation.NSLock
import platform.Foundation.NSRecursiveLock

// region Tencent Code
actual open class Lock {
    open fun lock() = Unit

    open fun unlock() = Unit

    open fun tryLock(): Boolean = false
}

private class NativeLockImpl : Lock() {
    private val nativeLock = NSLock()

    override fun lock() {
        nativeLock.lock()
    }

    override fun unlock() {
        nativeLock.unlock()
    }

    override fun tryLock(): Boolean {
        return nativeLock.tryLock()
    }
}

private class NativeReentrantLockImpl : Lock() {
    private val nativeLock = NSRecursiveLock()

    override fun lock() {
        nativeLock.lock()
    }

    override fun unlock() {
        nativeLock.unlock()
    }

    override fun tryLock(): Boolean {
        return nativeLock.tryLock()
    }
}

actual fun platformSynchronizedObject(): Lock {
    return NativeLockImpl()
}

actual fun platformReentrantLockObject(): Lock {
    return NativeReentrantLockImpl()
}

actual inline fun <R> synchronized(lock: Lock, block: () -> R): R {
    lock.lock()
    try {
        return block()
    } finally {
        lock.unlock()
    }
}
// endregion
