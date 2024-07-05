package androidx.compose.ui.node

/**
 * 文本相关信息提供的接口，用于给compose-ui的PlatformLayoutNode创建CATextLayer
 */
interface TextLayerProvider {

    /**
     * 返回文本的Layer
     */
    fun getTextLayer(): Any?
}