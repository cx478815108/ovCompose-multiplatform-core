package androidx.compose.runtime

var EnableIosRenderLayerV2 = false
    set(value) {
        field = value
        GlobalSwitch.notifyObservers()
    }

/** IOSParagraph开关 */
var EnableIOSParagraph = false

var EnableSkiaBackedCanvasLog = false

var DeleteRedundantGraphicsLayer = false

/* 强制开启 ViewProxy 复用 */
var ForceEnableViewProxyReuse = false

var ForceEnableTextAsyncPaint = false

object GlobalSwitch {
    private val observers = mutableListOf<(Boolean) -> Unit>()

    fun addObserver(observer: (Boolean) -> Unit) {
        observers.add(observer)
    }

    fun removeObserver(observer: (Boolean) -> Unit) {
        observers.remove(observer)
    }

    fun notifyObservers() {
        observers.forEach {
            it(EnableIosRenderLayerV2)
        }
    }
}

object ComposeTabService {

    private const val COMPOSE_GESTURE_ENABLE = "ios_compose_gesture"
    private const val COMPOSE_TEXT_DISABLE = "ios_compose_text_async_disable"
    private const val COMPOSE_ASYNC_TOUCH_ENABLE = "ios_compose_async_touch"
    private const val VIEW_PROXY_REUSE_ENABLE = "ios_compose_view_proxy_reuse_enable"
    private const val COMPOSE_IOS_SCROLL_ANIMATION_FIX_ENABLE = "ios_compose_scroll_animation_fix"
    private const val COMPOSE_TEXT_ASYNC_PAINT = "ios_compose_text_async_paint"
    private var tabService: ((tabKey: String, defaultValue: Boolean) -> Boolean)? = null

    fun injectTabService(service: (tabKey: String, defaultValue: Boolean) -> Boolean) {
        tabService = service
    }

    val composeIOSScrollAnimationFixUpEnable: Boolean by lazy {
        EnableIosRenderLayerV2 && (tabService?.invoke(COMPOSE_IOS_SCROLL_ANIMATION_FIX_ENABLE, false) ?: false)
    }

    val composeGestureEnable: Boolean by lazy {
        EnableIosRenderLayerV2 && (tabService?.invoke(COMPOSE_GESTURE_ENABLE, false) ?: false)
    }

    val textAsyncDecodeEnable: Boolean by lazy {
        val service = tabService
        if (service != null) !service.invoke(COMPOSE_TEXT_DISABLE, false) else true
    }

    /**
     * Reuse this key for dispatching render event asynchronously.
     */
    val sendTouchesAsynchronously: Boolean by lazy {
        // default to true, disable this if issue occurs with remote config.
        tabService?.invoke(COMPOSE_ASYNC_TOUCH_ENABLE, true) ?: true
    }

    val viewProxyReuseEnable: Boolean by lazy {
        if (ForceEnableViewProxyReuse) true else tabService?.invoke(VIEW_PROXY_REUSE_ENABLE, false)
            ?: false
    }

    val textAsyncPaint: Boolean by lazy {
        if (ForceEnableTextAsyncPaint) true else tabService?.invoke(COMPOSE_TEXT_ASYNC_PAINT, false)
            ?: false
    }
}

object CrashReporter {
    var reportImpl: ((throwable: Throwable) -> Unit)? = null

    fun reportThrowable(throwable: Throwable) {
        reportImpl?.invoke(throwable)
    }
}

