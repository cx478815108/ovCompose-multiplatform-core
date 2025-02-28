/*
 * Copyright 2020 The Android Open Source Project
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

package androidx.compose.ui.interop

import androidx.compose.runtime.Stable
import androidx.compose.ui.InternalComposeUiApi
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.layout.Measurable
import androidx.compose.ui.layout.MeasureResult
import androidx.compose.ui.layout.MeasureScope
import androidx.compose.ui.node.LayoutModifierNode
import androidx.compose.ui.node.ModifierNodeElement
import androidx.compose.ui.node.Nodes
import androidx.compose.ui.node.requireCoordinator
import androidx.compose.ui.platform.InspectorInfo
import androidx.compose.ui.platform.v2.UIViewLayer
import androidx.compose.ui.unit.Constraints
import platform.UIKit.UIView

/**
 * Designed for internal use only.
 */
@InternalComposeUiApi
@Stable
internal fun Modifier.uiViewLayer(viewCallback: (view: UIView) -> Unit) = this then UIViewLayerElement(viewCallback)

private data class UIViewLayerElement(
    val viewCallback: (view: UIView) -> Unit
) : ModifierNodeElement<UIViewLayerModifier>() {
    override fun create(): UIViewLayerModifier {
        return UIViewLayerModifier(viewCallback)
    }

    override fun update(node: UIViewLayerModifier) {
        node.viewCallback = viewCallback
    }

    override fun InspectorInfo.inspectableProperties() {
        name = "uiViewLayer"
    }
}

private class UIViewLayerModifier(
    var viewCallback: (view: UIView) -> Unit
) : LayoutModifierNode, Modifier.Node() {

    /**
     * We can skip remeasuring as we only need to rerun the placement block. we request it
     * manually in the update block.
     */
    override val shouldAutoInvalidate: Boolean get() = false

    val layerBlock: GraphicsLayerScope.() -> Unit = {}

    override fun MeasureScope.measure(
        measurable: Measurable,
        constraints: Constraints
    ): MeasureResult {
        val placeable = measurable.measure(constraints)
        return layout(placeable.width, placeable.height) {
            placeable.placeWithLayer(0, 0, layerBlock = layerBlock)
            dispatchViewCallback()
        }
    }

    private fun dispatchViewCallback() {
        // 这里增加对 UIViewLayer 的 invalidate,解决 viewCallback 回调时 混排未被添加上的问题
        (requireCoordinator(Nodes.Layout).wrapped?.layer as? UIViewLayer)?.invalidate()
        (requireCoordinator(Nodes.Layout).wrapped?.layer as? UIViewLayer)?.viewProxy?.view()?.let(viewCallback)
    }

    override fun toString(): String = buildString {
        append("UIViewLayerModifier")
    }
}
