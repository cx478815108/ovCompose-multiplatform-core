/*
 * Tencent is pleased to support the open source community by making ovCompose available.
 * Copyright (C) 2025 THL A29 Limited, a Tencent company. All rights reserved.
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

package androidx.compose.foundation.gestures.monitor

import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.staticCompositionLocalOf

internal val StaticScrollableMonitor = staticCompositionLocalOf<ScrollableMonitor?> { null }
internal val StaticPageNames = staticCompositionLocalOf<List<String>> { emptyList() }

@Composable
fun InstallScrollableMonitor(pageName: String, content: @Composable () -> Unit) {
    val localMonitor = sharedScrollableMonitor
    CompositionLocalProvider(
        StaticScrollableMonitor provides localMonitor,
        StaticPageNames provides StaticPageNames.current + pageName
    ) {
        content()
    }
}

@Composable
inline fun InstallScrollableMonitor(
    vararg pageNames: String,
    noinline content: @Composable () -> Unit
) {
    InstallScrollableMonitor(pageNames.asList(), content)
}

@Composable
fun InstallScrollableMonitor(pageNames: List<String>, content: @Composable () -> Unit) {
    val localMonitor = sharedScrollableMonitor
    CompositionLocalProvider(
        StaticScrollableMonitor provides localMonitor,
        StaticPageNames provides StaticPageNames.current + pageNames
    ) {
        content()
    }
}