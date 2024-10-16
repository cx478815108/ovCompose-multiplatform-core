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

package androidx.compose.foundation.lazy.layout

import androidx.compose.runtime.staticCompositionLocalOf

val LocalChoreographer = staticCompositionLocalOf<Choreographer> {
    error("CompositionLocal LocalChoreographer not provided")
}

/**
 * 简单版单线程的Choreographer,只在主线程使用,未实现线程安全
 * */
class Choreographer {

    /**
     * 绘制时间戳
     * */
    private var drawingTimeNs = 0L

    /**
     * 当前帧时间戳
     * */
    private var curFrameTimeNs = 0L

    /**
     * 上一帧时间戳
     * */
    private var preFrameTimeNs = 0L

    private val frameCallbacks = ArrayList<FrameCallback>()

    internal fun postFrameCallback(callback: FrameCallback) {
        if (!frameCallbacks.contains(callback)) {
            frameCallbacks.add(callback)
        }
    }

    internal fun removeFrameCallback(callback: FrameCallback) {
        frameCallbacks.remove(callback)
    }

    /**
     * 获取绘制时间戳,单位ns
     * */
    fun getDrawingTimeNs(): Long {
        return drawingTimeNs
    }

    /**
     * 获取一帧时间间隔,单位ns
     * */
    fun getFrameIntervalNs(): Long {
        return if (preFrameTimeNs == 0L) {
            frameIntervalNs
        } else {
            curFrameTimeNs - preFrameTimeNs
        }
    }

    /**
     * 获取当前帧时间戳,单位ns
     * */
    fun getCurFrameTimeNs(): Long {
        return curFrameTimeNs
    }

    /**
     * 获取下一帧时间戳,单位ns
     * */
    fun getNextFrameTimeNs(): Long {
        return curFrameTimeNs + getFrameIntervalNs()
    }


    /**
     * 每一帧vsync回调
     * */
    fun onVsync(timestamp: Long) {
        preFrameTimeNs = curFrameTimeNs
        curFrameTimeNs = timestamp
        if (frameCallbacks.isNotEmpty()) {
            frameCallbacks.forEach { it.doFrame(timestamp) }
            frameCallbacks.clear()
        }
    }

    /**
     * 触发Draw的时间
     * */
    fun onDraw(timestamp: Long) {
        drawingTimeNs = timestamp
    }

    companion object {
        // 默认帧间隔时间,按60帧算
        private const val frameIntervalNs = 1000L * 1000000 / 60
    }

    interface FrameCallback {
        fun doFrame(frameTimeNanos: Long)
    }
}