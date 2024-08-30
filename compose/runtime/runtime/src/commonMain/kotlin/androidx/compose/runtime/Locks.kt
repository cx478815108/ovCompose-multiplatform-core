package androidx.compose.runtime

import kotlinx.atomicfu.locks.SynchronizedObject

// region Tencent Code
interface Lock

interface PlatformSynchronizedObject : Lock {
    fun lock()

    fun unlock()

    fun tryLock(): Boolean
}

class SlowSynchronizedObject(
    val synchronizedObject: SynchronizedObject = SynchronizedObject()
) : Lock

interface LocksFactory {

    /* 创建普通的锁 */
    fun platformSynchronizedObject(): PlatformSynchronizedObject

    /* 创建可重入锁 */
    fun reentrantLockObject(): Lock
}

var locksFactory: LocksFactory? = null

fun platformSynchronizedObject(): Lock {
    val factory = locksFactory
    return factory?.reentrantLockObject() ?: SlowSynchronizedObject()
}

fun reentrantLockObject(): Lock {
    val factory = locksFactory
    return factory?.reentrantLockObject() ?: SlowSynchronizedObject()
}

inline fun <R> synchronized(lock: Lock, block: () -> R): R {
    return if (lock is PlatformSynchronizedObject) {
        lock.lock()
        try {
            return block()
        } finally {
            lock.unlock()
        }
    } else {
        val slowObject = lock as SlowSynchronizedObject
        kotlinx.atomicfu.locks.synchronized(slowObject.synchronizedObject, block)
    }
}
// endregion
