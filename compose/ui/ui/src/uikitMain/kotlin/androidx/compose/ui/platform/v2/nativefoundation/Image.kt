package androidx.compose.ui.platform.v2.nativefoundation

import androidx.compose.ui.uikit.utils.TMMDecodedImageFromPath
import platform.UIKit.UIImage

fun decodeUIImageFromPath(path: String): UIImage? {
    return TMMDecodedImageFromPath(path)
}
