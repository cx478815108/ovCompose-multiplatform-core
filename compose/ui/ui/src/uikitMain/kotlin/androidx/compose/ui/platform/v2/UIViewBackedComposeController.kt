@file:OptIn(ExperimentalForeignApi::class, InternalComposeUiApi::class)

package androidx.compose.ui.platform.v2

import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionContext
import androidx.compose.runtime.EnableIosRenderLayerV2
import androidx.compose.runtime.EnableSkiaBackedCanvasLog
import androidx.compose.ui.InternalComposeUiApi
import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.kLog
import androidx.compose.ui.node.OwnedLayer
import androidx.compose.ui.node.OwnedLayerFactory
import androidx.compose.ui.platform.PlatformContext
import androidx.compose.ui.scene.ComposeSceneContext
import androidx.compose.ui.scene.ComposeSceneLayer
import androidx.compose.ui.scene.SingleLayerComposeScene
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.window.UITouchesEventPhase
import kotlinx.cinterop.ExperimentalForeignApi
import kotlinx.coroutines.Dispatchers
import platform.CoreGraphics.CGRectGetHeight
import platform.CoreGraphics.CGRectGetWidth
import platform.UIKit.UIEvent
import platform.UIKit.UIScreen
import platform.UIKit.UIViewController
import kotlin.coroutines.CoroutineContext

class UIViewBackedComposeController(
    private val content: @Composable () -> Unit,
) : UIViewController(nibName = null, bundle = null) {

    init {
        EnableSkiaBackedCanvasLog = true
    }

    private val density = Density(UIScreen.mainScreen().scale.toFloat())

    private val layerFactory = object : OwnedLayerFactory() {
        override fun createLayer(
            density: Density,
            drawBlock: (Canvas) -> Unit,
            invalidateParentLayer: () -> Unit,
            onDestroy: () -> Unit
        ): OwnedLayer {
            return UIViewLayer(
                density,
                invalidateParentLayer,
                drawBlock,
                onDestroy,
                view
            )
        }
    }

    // 注意初始化顺序，明确写出来就是希望后续重构代码的时候思路更清晰
    private val mediator: ComposeSceneMediator = ComposeSceneMediator(
        controller = this,
        coroutineContext = Dispatchers.Main,
        composeSceneFactory = ::createComposeScene
    )

    @OptIn(InternalComposeUiApi::class)
    override fun viewDidLoad() {
        super.viewDidLoad()
        EnableIosRenderLayerV2 = true

        view.layer.masksToBounds = true
        mediator.scene.setLayerFactory(layerFactory)
        mediator.setContent { content() }
    }

    override fun viewWillAppear(animated: Boolean) {
        super.viewWillAppear(animated)
        kLog("viewWillAppear RootNodeOwnerEnableDraw = false")
    }

    @OptIn(ExperimentalForeignApi::class)
    override fun viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        val width = (CGRectGetWidth(view.frame) * density.density).toInt()
        val height = (CGRectGetHeight(view.frame) * density.density).toInt()
        kLog("viewWillLayoutSubviews width:$width height:${height}")
        // 内部应该要调整 mediator.scene.platformRootRenderLayer() 到对应的大小
        mediator.setSize(width, height)
        invalidate()
    }

    override fun viewDidDisappear(animated: Boolean) {
        super.viewDidDisappear(animated)
        EnableIosRenderLayerV2 = false
        kLog("viewDidDisappear RootNodeOwnerEnableDraw = true")
    }

    fun invalidate() {
        mediator.needRedraw()
    }

    @OptIn(InternalComposeUiApi::class)
    private fun createComposeScene(
        invalidate: () -> Unit,
        platformContext: PlatformContext,
        coroutineContext: CoroutineContext,
    ): androidx.compose.ui.scene.ComposeScene {
        return SingleLayerComposeScene(
            density = density,
            layoutDirection = LayoutDirection.Ltr,
            coroutineContext = coroutineContext,
            composeSceneContext = ComposeSceneContextImpl(platformContext),
            invalidate = invalidate,
        )
    }

    override fun touchesBegan(touches: Set<*>, withEvent: UIEvent?) {
        super.touchesBegan(touches, withEvent)

        withEvent?.let { event ->
            mediator.touchesDelegate.onTouchesEvent(view, event, UITouchesEventPhase.BEGAN)
        }
    }

    override fun touchesMoved(touches: Set<*>, withEvent: UIEvent?) {
        super.touchesMoved(touches, withEvent)

        withEvent?.let { event ->
            mediator.touchesDelegate.onTouchesEvent(view, event, UITouchesEventPhase.MOVED)
        }
    }

    override fun touchesCancelled(touches: Set<*>, withEvent: UIEvent?) {
        super.touchesCancelled(touches, withEvent)

        withEvent?.let { event ->
            mediator.touchesDelegate.onTouchesEvent(view, event, UITouchesEventPhase.CANCELLED)
        }
    }

    override fun touchesEnded(touches: Set<*>, withEvent: UIEvent?) {
        super.touchesEnded(touches, withEvent)

        withEvent?.let { event ->
            mediator.touchesDelegate.onTouchesEvent(view, event, UITouchesEventPhase.ENDED)
        }
    }
}

@InternalComposeUiApi
private class ComposeSceneContextImpl(
    override val platformContext: PlatformContext
) : ComposeSceneContext {
    override fun createPlatformLayer(
        density: Density,
        layoutDirection: LayoutDirection,
        focusable: Boolean,
        compositionContext: CompositionContext
    ): ComposeSceneLayer {
        // 暂不支持创建 PlatformLayer，即 ComposeXComponentControllerConfiguration.platformLayers 不能配置为 true
        throw UnsupportedOperationException("Unsupported create platform layer.")
    }
}