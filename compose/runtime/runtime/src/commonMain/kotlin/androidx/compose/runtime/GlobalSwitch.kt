package androidx.compose.runtime

var EnableIosRenderLayerV2 = false
    set(value) {
        field = value
        GlobalSwitch.notifyObservers()
    }

/**
 * IOSParagraph开关
 */
var EnableIOSParagraph = false

var EnableSkiaBackedCanvasLog = false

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

