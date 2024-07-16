package androidx.compose.ui.platform

import kotlinx.cinterop.toCValues
import org.jetbrains.skia.Bitmap
import org.jetbrains.skia.ColorAlphaType
import org.jetbrains.skia.ColorType
import platform.CoreFoundation.CFRelease
import platform.CoreGraphics.CGBitmapInfo
import platform.CoreGraphics.CGBlendMode
import platform.CoreGraphics.CGColorRenderingIntent
import platform.CoreGraphics.CGColorSpaceCreateDeviceRGB
import platform.CoreGraphics.CGContextDrawImage
import platform.CoreGraphics.CGContextScaleCTM
import platform.CoreGraphics.CGContextSetBlendMode
import platform.CoreGraphics.CGContextTranslateCTM
import platform.CoreGraphics.CGDataProviderCreateWithData
import platform.CoreGraphics.CGDataProviderRelease
import platform.CoreGraphics.CGImageAlphaInfo
import platform.CoreGraphics.CGImageCreate
import platform.CoreGraphics.CGImageRelease
import platform.CoreGraphics.CGRectMake
import platform.CoreGraphics.CGSizeMake
import platform.CoreGraphics.kCGBitmapByteOrder16Little
import platform.CoreGraphics.kCGBitmapByteOrder32Big
import platform.CoreGraphics.kCGBitmapByteOrder32Little
import platform.UIKit.UIGraphicsBeginImageContext
import platform.UIKit.UIGraphicsEndImageContext
import platform.UIKit.UIGraphicsGetCurrentContext
import platform.UIKit.UIGraphicsGetImageFromCurrentImageContext
import platform.UIKit.UIImage
import platform.posix.CHAR_BIT
import platform.posix.size_t

private fun computeCgAlphaInfoRgba(at: ColorAlphaType): CGBitmapInfo {
    val info: CGBitmapInfo = kCGBitmapByteOrder32Big
    return when (at) {
        ColorAlphaType.UNKNOWN -> info
        ColorAlphaType.OPAQUE -> info or CGImageAlphaInfo.kCGImageAlphaNoneSkipLast.value
        ColorAlphaType.PREMUL -> info or CGImageAlphaInfo.kCGImageAlphaPremultipliedLast.value
        ColorAlphaType.UNPREMUL -> info or CGImageAlphaInfo.kCGImageAlphaLast.value
    }
}

private fun computeCgAlphaInfoBgra(at: ColorAlphaType): CGBitmapInfo {
    val info: CGBitmapInfo = kCGBitmapByteOrder32Little
    return when (at) {
        ColorAlphaType.UNKNOWN -> info
        ColorAlphaType.OPAQUE -> info or CGImageAlphaInfo.kCGImageAlphaNoneSkipFirst.value
        ColorAlphaType.PREMUL -> info or CGImageAlphaInfo.kCGImageAlphaPremultipliedFirst.value
        ColorAlphaType.UNPREMUL -> info or CGImageAlphaInfo.kCGImageAlphaFirst.value
    }
}

private fun computeCgAlphaInfo4444(at: ColorAlphaType): CGBitmapInfo {
    val info: CGBitmapInfo = kCGBitmapByteOrder16Little
    return when (at) {
        ColorAlphaType.OPAQUE -> info or CGImageAlphaInfo.kCGImageAlphaNoneSkipLast.value
        else -> info or CGImageAlphaInfo.kCGImageAlphaPremultipliedLast.value
    }
}

fun bitmapToCGImage(bitmap: Bitmap): UIImage? {
    if (bitmap.width == 0 || bitmap.height == 0 || bitmap.drawsNothing()) {
        return null
    }
    val bitsPerComponent:size_t = if (bitmap.colorType == ColorType.ARGB_4444) 4u else 8u
    val bitmapInfo = bitmap.toCGBitmapInfo() ?: return null
    val bitmapResult = if (bitmap.colorType == ColorType.RGB_565) {
        val copyBitmap = Bitmap()
        copyBitmap.allocPixels(bitmap.imageInfo.withColorType(ColorType.RGBA_8888))
        bitmap.readPixels(copyBitmap.imageInfo, copyBitmap.rowBytes, 0, 0)
        copyBitmap
    } else {
        bitmap
    }

    val byteSize = bitmapResult.computeByteSize()
    val pixels = bitmapResult.readPixels(bitmapResult.imageInfo, bitmapResult.rowBytes, 0, 0)
    val bytesPerPixel = (bitmapResult.imageInfo.bytesPerPixel * CHAR_BIT).toULong()
    //TODO: ginsengguan releaseData
    val dataRef = CGDataProviderCreateWithData(
        null,
        pixels?.toCValues(),
        byteSize.toULong(),
        null
    )
    val width = bitmapResult.width
    val height = bitmapResult.height
    val imageRef = CGImageCreate(
        width.toULong(),
        height.toULong(),
        bitsPerComponent,
        bytesPerPixel,
        bitmapResult.rowBytes.toULong(),
        CGColorSpaceCreateDeviceRGB(),
        bitmapInfo,
        dataRef,
        null,
        false,
        CGColorRenderingIntent.kCGRenderingIntentDefault
    )
    UIGraphicsBeginImageContext(CGSizeMake(width.toDouble(), height.toDouble()))
    val cgContext = UIGraphicsGetCurrentContext()
    CGContextTranslateCTM(cgContext, 0.0, height.toDouble())
    CGContextScaleCTM(cgContext, 1.0, -1.0)
    CGContextSetBlendMode(cgContext, CGBlendMode.kCGBlendModeCopy)
    CGContextDrawImage(
        cgContext,
        CGRectMake(0.0, 0.0, width.toDouble(), height.toDouble()),
        imageRef
    )

    val image = UIGraphicsGetImageFromCurrentImageContext()
    UIGraphicsEndImageContext()

    CGDataProviderRelease(dataRef)
    CGImageRelease(imageRef)
    return image
}

fun Bitmap.toCGBitmapInfo(): CGBitmapInfo? {
    return when (this.colorType) {
        ColorType.RGB_565 -> computeCgAlphaInfoRgba(this.alphaType)
        ColorType.RGBA_8888 -> computeCgAlphaInfoRgba(this.alphaType)
        ColorType.BGRA_8888 -> computeCgAlphaInfoBgra(this.alphaType)
        ColorType.ARGB_4444 -> computeCgAlphaInfo4444(this.alphaType)
        else -> null
    }
}