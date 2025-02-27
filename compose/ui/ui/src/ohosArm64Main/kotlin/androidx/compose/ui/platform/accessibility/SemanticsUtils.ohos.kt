package androidx.compose.ui.platform.accessibility

import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.semantics.SemanticsNode
import androidx.compose.ui.semantics.SemanticsOwner

internal class SemanticsNodeWithAdjustedBounds(
    val semanticsNode: SemanticsNode,
    val adjustedBounds: Rect
)

internal val DefaultFakeNodeBounds = Rect(0f, 0f, 10f, 10f)

internal fun SemanticsOwner.getAllHierarchicalTraversalSemanticsNodesToMap(): Map<Int, SemanticsNodeWithAdjustedBounds> =
    unmergedRootSemanticsNode
        .hierarchicalTraversal {
            (it.layoutNode.isPlaced && it.layoutNode.isAttached) || it.isFake
        }
        .associateBy(
            keySelector = { it.id },
            valueTransform = { node ->
                val bounds = if (node.isFake) {
                    val parentNode = node.parent
                    // use parent bounds for fake node
                    if (parentNode?.layoutInfo?.isPlaced == true) {
                        parentNode.boundsInRoot
                    } else {
                        DefaultFakeNodeBounds
                    }
                } else {
                    node.touchBoundsInRoot
                }
                SemanticsNodeWithAdjustedBounds(node, bounds)
            }
        )

private fun SemanticsNode.hierarchicalTraversal(predicate: (SemanticsNode) -> Boolean) =
    hierarchicalTraversal(predicate) { replacedChildren }

// hierarchical traversal.
private fun <T> T.hierarchicalTraversal(
    predicate: (T) -> Boolean,
    children: T.() -> Collection<T>
) = sequence {
    val queue = mutableListOf(this@hierarchicalTraversal)
    while (queue.isNotEmpty()) {
        val node = queue.removeFirst()
        if (predicate(node)) {
            yield(node)
            queue.addAll(node.children())
        }
    }
}