package androidx.compose.ui.platform.textinput

internal interface InputConnection {

    fun insertText(text: String)

    fun deleteBackward()

    fun performEditorAction(editorAction: Int): Boolean
}