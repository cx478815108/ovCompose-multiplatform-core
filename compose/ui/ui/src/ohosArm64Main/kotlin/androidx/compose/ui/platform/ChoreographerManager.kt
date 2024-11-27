/*
 * Copyright 2024 The Android Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package androidx.compose.ui.platform

import androidx.compose.ui.createSynchronizedObject
import androidx.compose.ui.synchronized

/**
 * 只支持主线程的Choreographer单例管理类，vsync回调来自XComponent
 * */
object ChoreographerManager {

    private var lastTimestamp = 0L
    private val backingCallbacks1 = ArrayList<Choreographer.FrameCallback>()
    private val backingCallbacks2 = ArrayList<Choreographer.FrameCallback>()
    private var callbacks = backingCallbacks1

    private val lock = createSynchronizedObject()

    /**
     * 运行在主、子线程
     * */
    fun registerVsync(callback: Choreographer.FrameCallback) {
        synchronized(lock) {
            callbacks.add(callback)
        }
    }

    /**
     * 运行在主线程
     * */
    fun unregisterVsync(callback: Choreographer.FrameCallback) {
        synchronized(lock) {
            callbacks.remove(callback)
        }
    }


    /**
     * 运行在主线程
     * */
    fun onVsync(timestamp: Long) {
        if (lastTimestamp == timestamp) {
            return
        }
        lastTimestamp = timestamp
        var list: ArrayList<Choreographer.FrameCallback>? = null
        synchronized(lock) {
            list = callbacks
            callbacks = if (callbacks == backingCallbacks1) {
                backingCallbacks2
            } else {
                backingCallbacks1
            }
        }
        list?.forEach { it.doFrame(timestamp) }
        list?.clear()
    }
}