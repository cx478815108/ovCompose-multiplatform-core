/*
 * Copyright 2019 The Android Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package android.x.compose.ui.graphics

import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.ImageBitmapConfig
import androidx.compose.ui.graphics.SkiaBackedImageBitmap
import androidx.compose.ui.graphics.asSkiaBitmap
import androidx.compose.ui.graphics.colorspace.ColorSpace
import androidx.compose.ui.graphics.colorspace.ColorSpaces
import kotlinx.cinterop.convert
import kotlinx.cinterop.memScoped
import kotlinx.cinterop.toCValues
import org.jetbrains.skia.Bitmap
import platform.CoreFoundation.CFDataCreate
import platform.CoreFoundation.CFRelease
import platform.CoreGraphics.CGColorSpaceGetModel
import platform.CoreGraphics.CGImageGetBitmapInfo
import platform.CoreGraphics.CGImageGetBitsPerComponent
import platform.CoreGraphics.CGImageGetBitsPerPixel
import platform.CoreGraphics.CGImageGetColorSpace
import platform.CoreGraphics.CGImageGetHeight
import platform.CoreGraphics.CGImageGetWidth
import platform.CoreGraphics.CGImageRef
import platform.CoreGraphics.CGImageRelease
import platform.CoreGraphics.CGImageRetain
import platform.CoreGraphics.kCGBitmapAlphaInfoMask
import platform.CoreGraphics.kCGColorSpaceModelMonochrome
import platform.CoreGraphics.kCGColorSpaceModelRGB
import platform.ImageIO.CGImageSourceCreateImageAtIndex
import platform.ImageIO.CGImageSourceCreateWithData
import kotlin.native.ref.createCleaner

class UikitImageBitmap(internal val bitmap: CGImageRef) : ImageBitmap {

    // TODO, 如果单纯使用 Kotlin-Native 的Cleaner，可能会在kotlin-native没有引用了，
    // 但是iOS的控件还在使用这个CGImage，需要进一步看看会不会crash，后续看怎么进一步处理。
    private val cleaner = createCleaner(bitmap) {
        CGImageRelease(it)
    }
    override val width: Int
        get() = CGImageGetWidth(bitmap).toInt()
    override val height: Int
        get() = CGImageGetHeight(bitmap).toInt()
    override val config: ImageBitmapConfig
        get() = imageFormatFromCGImage(bitmap)
    // TODO, 获取真实的ColorSpace
    override val colorSpace: ColorSpace
        get() = ColorSpaces.Srgb
    override val hasAlpha: Boolean
        get() = (CGImageGetBitmapInfo(bitmap).toInt() and kCGBitmapAlphaInfoMask.toInt()) != 0

    override var extensionValue: Int = 0
    override fun readPixels(
        buffer: IntArray,
        startX: Int,
        startY: Int,
        width: Int,
        height: Int,
        bufferOffset: Int,
        stride: Int
    ) {
        // TODO
        memScoped {
        }
    }

    override fun prepareToDraw() {
        // TODO
    }


    private fun imageFormatFromCGImage(imageRef: CGImageRef): ImageBitmapConfig {
        val colorSpace = CGImageGetColorSpace(imageRef)
        val colorSpaceModel = CGColorSpaceGetModel(colorSpace)
        val bitsPerComponent = CGImageGetBitsPerComponent(imageRef).toInt()
        val bitsPerPixel = CGImageGetBitsPerPixel(imageRef).toInt()
        val bitmapInfo = CGImageGetBitmapInfo(imageRef)
        val hasAlpha = (bitmapInfo.toInt() and kCGBitmapAlphaInfoMask.toInt()) != 0

        if (colorSpaceModel == kCGColorSpaceModelRGB) {
            if (bitsPerComponent == 8 && bitsPerPixel == 32 && hasAlpha) {
                return ImageBitmapConfig.Argb8888
            } else if (bitsPerComponent == 5 && bitsPerPixel == 16 && !hasAlpha) {
                return ImageBitmapConfig.Rgb565
            }
        } else if (colorSpaceModel == kCGColorSpaceModelMonochrome) {
            if (bitsPerComponent == 8 && bitsPerPixel == 8 && hasAlpha) {
                return ImageBitmapConfig.Alpha8
            }
        }

        return ImageBitmapConfig.Unknown
    }

}

fun ByteArray.toCGImageRef(): ImageBitmap? {
    // 将 ByteArray 转换为 NSData
    val imageData = this
    val nsData = memScoped {
        CFDataCreate(null, imageData.toUByteArray().toCValues(), imageData.size.convert())
    }
    // 创建 CGImageSourceRef 对象
    val imageSource = CGImageSourceCreateWithData(nsData, null)

    // 从 CGImageSourceRef 创建 CGImageRef 对象
    val cgImage = CGImageSourceCreateImageAtIndex(imageSource, 0U, null)

    // 释放资源
    CFRelease(imageSource)
    return cgImage?.let {
        UikitImageBitmap(it)
    }
}

fun ImageBitmap.asCGImage(): CGImageRef? =
    when (this) {
        is UikitImageBitmap -> bitmap
        is SkiaBackedImageBitmap -> bitmapToCGImage(bitmap)?.CGImage
        else -> throw UnsupportedOperationException("Unable to obtain CGImageRef")
    }