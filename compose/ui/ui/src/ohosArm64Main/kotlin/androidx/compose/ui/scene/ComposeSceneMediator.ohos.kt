package androidx.compose.ui.scene

import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.ExperimentalComposeApi
import androidx.compose.runtime.InternalComposeApi
import androidx.compose.ui.InternalComposeUiApi
import androidx.compose.ui.arkui.InternalArkUIViewController
import androidx.compose.ui.arkui.TouchEvent
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.input.pointer.HistoricalChange
import androidx.compose.ui.input.pointer.PointerEventType
import androidx.compose.ui.input.pointer.PointerId
import androidx.compose.ui.input.pointer.PointerType
import androidx.compose.ui.interop.ArkUIInteropContext
import androidx.compose.ui.interop.OhosTrace
import androidx.compose.ui.napi.JsEnv
import androidx.compose.ui.platform.PlatformContext
import androidx.compose.ui.platform.PlatformContextImpl
import androidx.compose.ui.platform.PlatformWindowContext
import androidx.compose.ui.platform.createPointersByChangedTouches
import androidx.compose.ui.platform.ohos.ohos_create_native_touch_event_from_jsevent
import androidx.compose.ui.platform.pointerEventType
import androidx.compose.ui.unit.IntRect
import androidx.compose.ui.util.fastForEach
import androidx.compose.ui.window.ComposeArkUIViewControllerConfiguration
import kotlin.coroutines.CoroutineContext
import kotlinx.cinterop.pointed
import org.jetbrains.skiko.currentNanoTime
import platform.ohos.napi_env
import platform.ohos.napi_value

@InternalComposeUiApi
internal class ComposeSceneMediator(
    private val controller: InternalArkUIViewController,
    private val configuration: ComposeArkUIViewControllerConfiguration,
    private val windowContext: PlatformWindowContext,
    private val interopContext: ArkUIInteropContext,
    val coroutineContext: CoroutineContext,
    composeSceneFactory: (
        invalidate: () -> Unit,
        platformContext: PlatformContext,
        coroutineContext: CoroutineContext
    ) -> ComposeScene
) {
    private var dispose = false
    private var sizeChange = false

    @OptIn(InternalComposeApi::class, ExperimentalComposeApi::class)
    private val platformContext: PlatformContext by lazy {
        PlatformContextImpl(
            windowContext.windowInfo,
            configuration.internalGetDensity
        )
    }

    private val scene: ComposeScene by lazy {
        composeSceneFactory(
            controller::invalidate,
            platformContext,
            coroutineContext
        )
    }

    private val render: ComposeSceneRender by lazy {
        ComposeSceneRender(onDraw = scene::render)
    }

    @OptIn(InternalComposeApi::class, ExperimentalComposeApi::class)
    fun setSize(width: Int, height: Int) {
        scene.density = configuration.internalGetDensity()
        val bounds = scene.boundsInWindow
        if (bounds?.width != width || bounds.height != height) {
            scene.boundsInWindow = IntRect(0, 0, width, height)
            render.setSize(width, height)
            sizeChange = true
        }
    }

    fun setContent(content: @Composable () -> Unit) {
        scene.setContent { ProvideComposeSceneMediatorCompositionLocals(content) }
    }

    fun onDraw(id: String, timestamp: Long, targetTimestamp: Long) {
        notifySizeChange(id)
        render.draw(targetTimestamp)
        // processInteropActions needs to be placed behind render.draw() to avoid drawing out of sync problems
        processInteropActions()
    }

    fun dispose() {
        // scene close 后会释放里面的资源，不用再 scene = null
        dispose = true
        scene.close()
        render.close()
        // After scene is disposed all ArkUI interop actions can't be deferred to be synchronized with rendering
        // Thus they need to be executed now.
        processInteropActions()
    }

    private fun processInteropActions() {
        val interopTransaction = interopContext.retrieve()
        interopTransaction.actions.fastForEach { it() }
    }

    private fun notifySizeChange(id: String) {
        if (sizeChange) {
            sizeChange = false
        }
    }

    // The set of the changed and active pointers.
    private val activeChangedPointers = mutableMapOf<PointerId, ComposeScenePointer>()
    private fun <K, V> MutableMap<K, V>.removeIf(predicate: (Map.Entry<K, V>) -> Boolean) {
        val iterator = iterator()
        while (iterator.hasNext()) {
            if (predicate(iterator.next())) {
                iterator.remove()
            }
        }
    }

    // 原本的方案还需要链接一个 so 库，太麻烦了
    @Deprecated("使用重载函数 sendPointerEvent(napi_env, napi_value) 直接通过 kotlin 代码读取数值")
    @OptIn(InternalComposeApi::class, ExperimentalComposeApi::class)
    fun sendPointerEvent(nativeTouchEvent: napi_value): Boolean {
        val nativeTouchObject = ohos_create_native_touch_event_from_jsevent(nativeTouchEvent)
            ?: return false

        val eventType = nativeTouchObject.pointerEventType()

        suppressGCIfNeed(eventType)

        val changedPointers = nativeTouchObject.createPointersByChangedTouches(configuration.internalGetDensity().density)
        val timestamp = nativeTouchObject.pointed.timeStamp

        val position = changedPointers.firstOrNull()?.position ?: return false

        // remove the inactive touches.
        activeChangedPointers.removeIf { (_, pointer) -> !pointer.pressed }
        // put the changed touches.
        activeChangedPointers.putAll(changedPointers.associateBy { it.id })
        val pointers = activeChangedPointers.values.toList()
        // Test whether the event hits the interopView. If so, return false and skip the event.
        val nativeEvent = TouchEvent(nativeTouchEvent)
        // 临时屏蔽异步发送事件，解决响应时延变长问题
        /*scope.launch {
            if (dispose) {
                return@launch
            }*/
        OhosTrace.traceSync("sendPointerEvent") {
            scene.sendPointerEvent(
                eventType = eventType,
                pointers = pointers,
                timeMillis = timestamp,
                nativeEvent = nativeEvent
            )
        }
        // }
        return true
    }

    @OptIn(InternalComposeApi::class, ExperimentalComposeApi::class)
    fun sendPointerEvent(env: napi_env, event: napi_value): Boolean {
        val eventType = event.pointerEventType
        suppressGCIfNeed(eventType)

        val changedPointers = event.getChangedPointers(configuration.internalGetDensity().density)
        if (changedPointers.isEmpty()) return false

        // remove the inactive touches.
        activeChangedPointers.removeIf { (_, pointer) -> !pointer.pressed }
        // put the changed touches.
        activeChangedPointers.putAll(changedPointers.associateBy { it.id })
        val pointers = activeChangedPointers.values.toList()

        OhosTrace.traceSync("sendPointerEvent") {
            scene.sendPointerEvent(
                eventType = eventType,
                pointers = pointers,
                timeMillis = event.timestamp,
                nativeEvent = TouchEvent(event)
            )
        }
        return true
    }


    @OptIn(InternalComposeApi::class, ExperimentalComposeApi::class)
    private fun suppressGCIfNeed(eventType: PointerEventType) {
        when (eventType) {
            PointerEventType.Move -> {
                // Do nothing when move.
            }

            PointerEventType.Press -> {
                configuration.internalStartGCSuppressor()
            }

            else -> {
                configuration.internalStopGCSuppressor()
            }
        }
    }

    @Composable
    private fun ProvideComposeSceneMediatorCompositionLocals(content: @Composable () -> Unit) {
        CompositionLocalProvider(content = content)
    }

    fun getViewHeight() = scene.boundsInWindow?.height ?: 0

    companion object {
        private const val TYPE = "type"
        private const val TIMESTAMP = "timestamp"

        private val napi_value.pointerEventType: PointerEventType
            get() = JsEnv.getValueInt32(JsEnv.getNamedProperty(this, TYPE), -1).asPointerEventType()

        private fun Int.asPointerEventType(): PointerEventType = when (this) {
            0 -> PointerEventType.Press // TouchType.Down
            1 -> PointerEventType.Release // Up
            2 -> PointerEventType.Move // Move
            3 -> PointerEventType.Release  // Cancel
            else -> PointerEventType.Unknown
        }

        private fun PointerEventType.isPressed(): Boolean =
            this == PointerEventType.Press || this == PointerEventType.Move

        private val napi_value.timestamp: Long
            get() {
                val nanoTime =
                    JsEnv.getValueInt64(JsEnv.getNamedProperty(this, TIMESTAMP), currentNanoTime())
                return (nanoTime / 1E6).toLong()
            }

        private fun napi_value.getChangedPointers(density: Float): List<ComposeScenePointer> {

            val historicalPoints = mutableListOf<HistoricalChange>()
            val historicalPointsFun = JsEnv.getNamedProperty(this, "getHistoricalPoints")
            JsEnv.callFunction(this, historicalPointsFun)?.forEachArray { historicalPoint ->
                if (historicalPoint != null) {
                    val timestamp = historicalPoint.timestamp
                    // TODO: Gavin 2024/12/24 avoid boxing
                    val x = JsEnv.getValueDouble(JsEnv.getNamedProperty(historicalPoint, "x"))
                        ?.toFloat()
                    val y = JsEnv.getValueDouble(JsEnv.getNamedProperty(historicalPoint, "y"))
                        ?.toFloat()
                    if (x != null && y != null) {
                        historicalPoints.add(
                            HistoricalChange(
                                uptimeMillis = timestamp,
                                position = Offset(x * density, y * density)
                            )
                        )
                    }
                }
            }

            val changedPointers = mutableListOf<ComposeScenePointer>()
            JsEnv.getNamedProperty(this, "changedTouches")?.forEachArray { touchEvent ->
                if (touchEvent != null) {
                    // TODO: Gavin 2024/12/24 avoid boxing
                    val x = JsEnv.getValueDouble(JsEnv.getNamedProperty(touchEvent, "x"))?.toFloat()
                    val y = JsEnv.getValueDouble(JsEnv.getNamedProperty(touchEvent, "y"))?.toFloat()
                    val type = JsEnv.getValueInt32(JsEnv.getNamedProperty(touchEvent, "type"))
                    val id = JsEnv.getValueInt64(JsEnv.getNamedProperty(touchEvent, "id"))
                    if (x != null && y != null && type != null && id != null) {
                        changedPointers.add(
                            ComposeScenePointer(
                                id = PointerId(id),
                                position = Offset(x * density, y * density),
                                pressed = type.asPointerEventType().isPressed(),
                                type = PointerType.Touch,
                                pressure = 1f,
                                historical = historicalPoints
                            )
                        )
                    }
                }
            }
            return changedPointers
        }

        private inline fun napi_value.forEachArray(
            crossinline block: (napi_value?) -> Unit
        ) {
            val count = JsEnv.getArrayLength(this)
            repeat(count) {
                block(JsEnv.getElement(this, it))
            }
        }
    }
}