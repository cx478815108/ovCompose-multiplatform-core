package androidx.compose.ui.arkui.window

import androidx.compose.ui.arkui.messenger.MessengerOwner
import androidx.compose.ui.arkui.messenger.onReceive

/**
 * Window Stage Manager
 *
 * @author gavinbaoliu
 * @since 2025/4/7
 */
internal class WindowStageManager(
    messengerOwner: MessengerOwner
) : MessengerOwner by messengerOwner {

    private val onWindowStageEventBlocks: MutableList<(WindowStageEvent) -> Unit> = mutableListOf()

    init {
        messenger.onReceive(RECEIVE_ON_WINDOW_STAGE_EVENT, ::onReceiveWindowStageEvent)
    }

    fun onWindowStageEvent(block: (WindowStageEvent) -> Unit): () -> Unit {
        onWindowStageEventBlocks.add(block)
        return { onWindowStageEventBlocks.remove(block) }
    }

    private fun onReceiveWindowStageEvent(message: String) {
        WindowStageEvent.valueOfOrNull(message)?.let { event ->
            onWindowStageEventBlocks.forEach { it(event) }
        }
    }

    companion object {
        private const val RECEIVE_ON_WINDOW_STAGE_EVENT =
            "compose.ui:WindowStage.onWindowStageEvent"
    }
}

internal enum class WindowStageEvent(val value: String) {
    SHOWN("SHOWN"), HIDDEN("HIDDEN"), RESUMED("RESUMED"), PAUSED("PAUSED");

    companion object {
        fun valueOfOrNull(value: String): WindowStageEvent? =
            WindowStageEvent.entries.find { it.value == value }
    }
}

internal val WindowStageEvent.isForeground
    get() = this == WindowStageEvent.SHOWN || this == WindowStageEvent.RESUMED