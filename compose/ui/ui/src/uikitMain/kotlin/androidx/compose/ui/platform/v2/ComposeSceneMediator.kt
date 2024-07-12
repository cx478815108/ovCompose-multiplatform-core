@file:OptIn(ExperimentalForeignApi::class, ExperimentalComposeUiApi::class)

package androidx.compose.ui.platform.v2

import androidx.compose.runtime.Composable
import androidx.compose.ui.ExperimentalComposeUiApi
import androidx.compose.ui.InternalComposeUiApi
import androidx.compose.ui.input.InputMode
import androidx.compose.ui.input.InputModeManager
import androidx.compose.ui.input.pointer.PointerId
import androidx.compose.ui.input.pointer.PointerType
import androidx.compose.ui.platform.PlatformContext
import androidx.compose.ui.platform.WindowInfo
import androidx.compose.ui.scene.ComposeScene
import androidx.compose.ui.scene.ComposeScenePointer
import androidx.compose.ui.scene.historicalChangesForTouch
import androidx.compose.ui.scene.isPressed
import androidx.compose.ui.scene.offsetInView
import androidx.compose.ui.scene.toPointerEventType
import androidx.compose.ui.toDpOffset
import androidx.compose.ui.unit.IntRect
import androidx.compose.ui.unit.toOffset
import androidx.compose.ui.window.UITouchesEventPhase
import kotlinx.cinterop.CValue
import kotlinx.cinterop.ExperimentalForeignApi
import kotlinx.cinterop.useContents
import platform.CoreGraphics.CGPoint
import platform.UIKit.UIEvent
import platform.UIKit.UITouch
import platform.UIKit.UIView
import kotlin.coroutines.CoroutineContext

internal class WindowInfoImpl : WindowInfo {
    override val isWindowFocused: Boolean
        get() = false
}

internal class InputModeManagerImpl : InputModeManager {
    override val inputMode: InputMode = InputMode.Touch

    @ExperimentalComposeUiApi
    override fun requestInputMode(inputMode: InputMode): Boolean {
        return false
    }
}

interface Delegate {
    fun pointInside(point: CValue<CGPoint>, event: UIEvent?): Boolean
    fun onTouchesEvent(view: UIView, event: UIEvent, phase: UITouchesEventPhase)
}


@OptIn(InternalComposeUiApi::class)
internal class PlatformContextImpl(
) : PlatformContext {
    override val windowInfo: WindowInfo = WindowInfoImpl()
    override val inputModeManager: InputModeManager = InputModeManagerImpl()
}

@OptIn(InternalComposeUiApi::class)
internal class ComposeSceneMediator(
    private val controller: UIViewBackedComposeController,
    val coroutineContext: CoroutineContext,
    composeSceneFactory: (
        invalidate: () -> Unit,
        platformContext: PlatformContext,
        coroutineContext: CoroutineContext
    ) -> ComposeScene
) {

    val scene = composeSceneFactory(
        controller::invalidate,
        PlatformContextImpl(),
        coroutineContext
    )

    val touchesDelegate: Delegate by lazy {
        object : Delegate {
            override fun pointInside(point: CValue<CGPoint>, event: UIEvent?): Boolean =
                point.useContents {
                    val position = this.toDpOffset().toOffset(Density)
                    !scene.hitTestInteropView(position)
                }

            override fun onTouchesEvent(view: UIView, event: UIEvent, phase: UITouchesEventPhase) {
                scene.sendPointerEvent(
                    eventType = phase.toPointerEventType(),
                    pointers = event.touchesForView(view)?.map {
                        val touch = it as UITouch
                        val id = touch.hashCode().toLong()
                        val position = touch.offsetInView(view, Density.density)
                        ComposeScenePointer(
                            id = PointerId(id),
                            position = position,
                            pressed = touch.isPressed,
                            type = PointerType.Touch,
                            pressure = touch.force.toFloat(),
                            historical = event.historicalChangesForTouch(
                                touch,
                                view,
                                Density.density
                            )
                        )
                    } ?: emptyList(),
                    timeMillis = (event.timestamp * 1e3).toLong(),
                    nativeEvent = event
                )
            }
        }
    }

    private val redrawer = LayerRedrawer { render.draw(it) }

    fun needRedraw() {
        redrawer.needRedraw()
    }

    private val render: ComposeSceneRender by lazy {
        ComposeSceneRender(onDraw = scene::render)
    }

    fun setSize(width: Int, height: Int) {
        val bounds = scene.boundsInWindow
        if (bounds?.width != width || bounds.height != height) {
            scene.boundsInWindow = IntRect(0, 0, width, height)
            render.setSize(width, height)
        }
    }

    fun setContent(content: @Composable () -> Unit) {
        scene.setContent {
            content()
        }
    }

    fun dispose() {
        redrawer.dispose()
        scene.close()
    }
}