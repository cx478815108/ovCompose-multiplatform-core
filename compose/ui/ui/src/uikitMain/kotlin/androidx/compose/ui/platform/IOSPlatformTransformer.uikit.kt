package androidx.compose.ui.platform

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import platform.UIKit.UIColor
import platform.UIKit.UIFontWeight
import platform.UIKit.UIFontWeightBlack
import platform.UIKit.UIFontWeightThin

/**
 * 将[Color]转换成iOS平台的[UIColor]
 */
internal fun Color.toUIColor(): UIColor {
    return UIColor(
        red = red.toDouble(),
        green = green.toDouble(),
        blue = blue.toDouble(),
        alpha = alpha.toDouble()
    )
}

/**
 * 将[FontWeight]转换成iOS平台的[UIFontWeight]
 */
internal fun FontWeight.toUIFontWeight(): UIFontWeight = when (this) {
    // TODO: 实现FontWeight到UIFontWeight的转换
    FontWeight.Thin -> UIFontWeightThin
    FontWeight.Black -> UIFontWeightBlack
    else -> UIFontWeightThin
}

