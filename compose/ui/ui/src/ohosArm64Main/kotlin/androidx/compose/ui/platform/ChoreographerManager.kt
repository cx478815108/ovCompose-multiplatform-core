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

/**
 * 只支持主线程的Choreographer单例管理类，vsync回调来自XComponent
 * */
object ChoreographerManager {

    private var lastTimestamp = 0L
    private var callbacks = ArrayList<Choreographer.FrameCallback>()

    fun registerVsync(callback: Choreographer.FrameCallback) {
        callbacks.add(callback)
    }

    fun unregisterVsync(callback: Choreographer.FrameCallback) {
        callbacks.remove(callback)
    }

    fun onVsync(timestamp: Long) {
        if (lastTimestamp == timestamp) {
            return
        }
        lastTimestamp = timestamp
        callbacks.forEach { it.doFrame(timestamp) }
        callbacks.clear()
    }
}