package androidx.compose.ui.platform.v2

import kotlinx.cinterop.CValue
import kotlinx.cinterop.useContents
import platform.QuartzCore.CATransform3D
import platform.QuartzCore.CATransform3DConcat
import platform.QuartzCore.CATransform3DRotate
import platform.QuartzCore.CATransform3DScale
import platform.QuartzCore.CATransform3DTranslate
import kotlin.math.PI

fun CValue<CATransform3D>.rotateZ(rotation: Float): CValue<CATransform3D> {
    return CATransform3DRotate(this, rotation * PI / 180, 0.0, 0.0, 1.0)
}

fun CValue<CATransform3D>.rotateY(rotation: Float): CValue<CATransform3D> {
    return CATransform3DRotate(this, rotation * PI / 180, 0.0, 1.0, 0.0)
}

fun CValue<CATransform3D>.rotateX(rotation: Float): CValue<CATransform3D> {
    return CATransform3DRotate(this, rotation * PI / 180, 1.0, 0.0, 0.0)
}

fun CValue<CATransform3D>.translate(x: Float, y: Float): CValue<CATransform3D> {
    return CATransform3DTranslate(this, x.toDouble(), y.toDouble(), 0.0)
}

fun CValue<CATransform3D>.scale(x: Float, y: Float): CValue<CATransform3D> {
    return CATransform3DScale(this, x.toDouble(), y.toDouble(), 1.0)
}

operator fun CValue<CATransform3D>.times(other: CValue<CATransform3D>): CValue<CATransform3D> {
    return CATransform3DConcat(this, other)
}

fun CValue<CATransform3D>.toDebugString(): String {
    return useContents {
        """
            |CATransform3D: 
            |   ${m11} ${m12} ${m13} ${m14}|
            |   ${m21} ${m22} ${m23} ${m24}|
            |   ${m31} ${m32} ${m33} ${m34}|
            |   ${m41} ${m42} ${m43} ${m44}|
        """.trimIndent()
    }
}