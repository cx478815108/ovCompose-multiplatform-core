package androidx.compose.ui.window

import androidx.compose.runtime.ExperimentalComposeApi
import androidx.compose.runtime.InternalComposeApi
import androidx.compose.ui.scene.MultiLayerComposeScene
import androidx.compose.ui.scene.SingleLayerComposeScene
import androidx.compose.ui.unit.Density

/**
 * ComposeArkViewController 的配置类，负责配置 ComposeArkViewController 以及从其中接受一些信息
 *
 * @author gavinbaoliu
 * @since 2024/5/9
 */
class ComposeArkUIViewControllerConfiguration {

    /**
     * 是否使用平台化的 Layer
     *
     * 如果为 true 则使用 [SingleLayerComposeScene] 构建 Scene，调用平台化能力构建新的 Layer
     * 如果为 false 则使用 [MultiLayerComposeScene] 构建 Scene，其内部实现了多 Layer 的能力
     */
    @ExperimentalComposeApi
    internal var platformLayers: Boolean = false


    /**
     * 注入获取 Density 的方法
     */
    @InternalComposeApi
    @ExperimentalComposeApi
    // TODO: Gavin 2024/11/27 为了不依赖 knoi 进而影响开源，现由外部注入；后续升级鸿蒙 SDK，通过鸿蒙 SDK 获取
    var internalGetDensity: () -> Density = { error("need inject internalGetDensity") }

    /**
     * 抑制内存回收
     */
    @InternalComposeApi
    @ExperimentalComposeApi
    var internalStartGCSuppressor: () -> Unit = {}

    /**
     * 取消抑制内存回收
     */
    @InternalComposeApi
    @ExperimentalComposeApi
    var internalStopGCSuppressor: () -> Unit = {}
}