package androidx.compose.ui.platform.v2.nativefoundation

import androidx.compose.runtime.PlatformSynchronizedObject
import platform.Foundation.NSLock
import platform.Foundation.NSRecursiveLock

internal class NativeLockImpl : PlatformSynchronizedObject {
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

internal class NativeReentrantLockImpl : PlatformSynchronizedObject {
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