package androidx.compose.runtime

var EnableIosRenderLayer = false
    set(value) {
        field = value
        if (value) {
            EnableIosRenderLayerV2 = false
        }
    }

var EnableIosRenderLayerV2 = false
    set(value) {
        field = value
        if (value) {
            EnableIosRenderLayer = false
        }
    }

var EnableSkiaBackedCanvasLog = true

//切换Skia绘制方案或者UILabel映射方案
var EnableTextSkiaLayer = true


