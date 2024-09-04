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
import androidx.compose.ui.graphics.colorspace.ColorSpace
import androidx.compose.ui.graphics.colorspace.ColorSpaces
import kotlinx.cinterop.addressOf
import kotlinx.cinterop.useContents
import kotlinx.cinterop.usePinned
import platform.CoreGraphics.CGBitmapContextCreate
import platform.CoreGraphics.CGBitmapContextCreateImage
import platform.CoreGraphics.CGColorSpaceCreateDeviceRGB
import platform.CoreGraphics.CGColorSpaceGetModel
import platform.CoreGraphics.CGColorSpaceRelease
import platform.CoreGraphics.CGContextDrawImage
import platform.CoreGraphics.CGContextRelease
import platform.CoreGraphics.CGImageGetBitmapInfo
import platform.CoreGraphics.CGImageGetBitsPerComponent
import platform.CoreGraphics.CGImageGetBitsPerPixel
import platform.CoreGraphics.CGImageGetColorSpace
import platform.CoreGraphics.CGImageRef
import platform.CoreGraphics.CGRectMake
import platform.CoreGraphics.kCGBitmapAlphaInfoMask
import platform.CoreGraphics.kCGColorSpaceModelMonochrome
import platform.CoreGraphics.kCGColorSpaceModelRGB
import platform.Foundation.NSData
import platform.Foundation.dataWithBytes
import platform.UIKit.UIImage

class UikitImageBitmap(internal val uiImage: UIImage) : ImageBitmap {

    override val width: Int
        get() = uiImage.size.useContents {
            width.toInt()
        }
    override val height: Int
        get() = uiImage.size.useContents {
            height.toInt()
        }
    override val config: ImageBitmapConfig
        get() = imageFormatFromCGImage(uiImage.CGImage)

    // TODO, 获取真实的ColorSpace
    override val colorSpace: ColorSpace
        get() = ColorSpaces.Srgb
    override val hasAlpha: Boolean
        get() = (CGImageGetBitmapInfo(uiImage.CGImage).toInt() and kCGBitmapAlphaInfoMask.toInt()) != 0

    override fun readPixels(
        buffer: IntArray,
        startX: Int,
        startY: Int,
        width: Int,
        height: Int,
        bufferOffset: Int,
        stride: Int
    ) {
        // TODO 暂时不需要
    }

    override fun prepareToDraw() {
        // TODO 暂时不需要
    }


    private fun imageFormatFromCGImage(imageRef: CGImageRef?): ImageBitmapConfig {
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

/**
 * 从kotlin直接创建UIImage，由于拷贝，耗时高于直接从OC创建，未来图片库实现时，可以直接从OC创建
 */
fun ByteArray.toUIImage(): ImageBitmap? {
    this.usePinned {
        // 如果使用 dataWithBytesNoCopy, NSData 释放的时候会回收 ByteArray，可能会导致内存问题。
        val data = NSData.dataWithBytes(it.addressOf(0), size.toULong())
        UIImage.imageWithData(data)?.apply {
            return UikitImageBitmap(decodeCGImage(this))
        }
    }
    return null
}

fun ImageBitmap.asCGImage(): CGImageRef? =
    when (this) {
        is UikitImageBitmap -> uiImage.CGImage()
        is SkiaBackedImageBitmap -> bitmapToCGImage(bitmap)?.CGImage
        else -> throw UnsupportedOperationException("Unable to obtain CGImageRef")
    }

private fun decodeCGImage(uiImage: UIImage): UIImage {

    uiImage.size.useContents {
        val colorSpace = CGColorSpaceCreateDeviceRGB()
        val context = CGBitmapContextCreate(
            null,
            width.toULong(),
            height.toULong(),
            8u,
            0u,
            colorSpace,
            2u
        )

        CGContextDrawImage(
            context,
            CGRectMake(0.0, 0.0, width, height),
            uiImage.CGImage
        )

        val decodedImage = CGBitmapContextCreateImage(context)
        CGContextRelease(context)
        CGColorSpaceRelease(colorSpace)

        return UIImage.imageWithCGImage(decodedImage)
    }
}