package androidx.compose.runtime

var EnableIosRenderLayerV2 = false
    set(value) {
        field = value
        GlobalSwitch.notifyObservers()
    }

var EnableSkiaBackedCanvasLog = false

//切换Skia绘制方案或者UILabel映射方案
var EnableTextSkiaLayer = true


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

