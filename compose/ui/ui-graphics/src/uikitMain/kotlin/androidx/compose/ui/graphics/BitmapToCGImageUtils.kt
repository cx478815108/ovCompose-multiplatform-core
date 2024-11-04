package androidx.compose.ui.graphics

import kotlinx.cinterop.toCValues
import org.jetbrains.skia.Bitmap
import org.jetbrains.skia.ColorAlphaType
import org.jetbrains.skia.ColorType
import platform.CoreGraphics.CGBitmapInfo
import platform.CoreGraphics.CGBlendMode
import platform.CoreGraphics.CGColorRenderingIntent
import platform.CoreGraphics.CGColorSpaceCreateDeviceGray
import platform.CoreGraphics.CGColorSpaceCreateDeviceRGB
import platform.CoreGraphics.CGColorSpaceRelease
import platform.CoreGraphics.CGContextDrawImage
import platform.CoreGraphics.CGContextScaleCTM
import platform.CoreGraphics.CGContextSetBlendMode
import platform.CoreGraphics.CGContextTranslateCTM
import platform.CoreGraphics.CGDataProviderCreateWithData
import platform.CoreGraphics.CGDataProviderRef
import platform.CoreGraphics.CGDataProviderRelease
import platform.CoreGraphics.CGImageAlphaInfo
import platform.CoreGraphics.CGImageByteOrderInfo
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
    val bitsPerComponent: size_t = if (bitmap.colorType == ColorType.ARGB_4444) 4u else 8u
    val bitmapInfo = bitmap.toCGBitmapInfo() ?: return null
    val bitmapResult = if (bitmap.colorType == ColorType.RGB_565) {
        val copyBitmap = Bitmap()
        copyBitmap.allocPixels(bitmap.imageInfo.withColorType(ColorType.RGBA_8888))
        bitmap.readPixels(copyBitmap.imageInfo, copyBitmap.rowBytes, 0, 0)
        copyBitmap
    } else {
        if (bitmap.colorType != ColorType.ALPHA_8) {
            bitmap
        } else {
            val copyBitmap = Bitmap()
            copyBitmap.allocPixels(bitmap.imageInfo.withColorType(ColorType.RGBA_8888))
            bitmap.readPixels(copyBitmap.imageInfo, copyBitmap.rowBytes, 0, 0)
            copyBitmap
        }
    }
    val dataRef = createCGDataProvider(bitmapResult)
    val width = bitmapResult.width
    val height = bitmapResult.height
    // 由于iOS不支持Alpha8类型的图，所以会将Alpha8的图转成RGBA8888，每个像素占的字节也要从1byte转换成4byte
    val alpha8Ratio = if (bitmap.colorType == ColorType.ALPHA_8) 4u else 1u
    val bytesPerPixel = (bitmapResult.imageInfo.bytesPerPixel * CHAR_BIT).toULong() * alpha8Ratio
    val colorSpaceRef = CGColorSpaceCreateDeviceRGB()
    val imageRef = CGImageCreate(
        width.toULong(),
        height.toULong(),
        bitsPerComponent,
        bytesPerPixel,
        bitmapResult.rowBytes.toULong() * alpha8Ratio,
        colorSpaceRef,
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
    CGColorSpaceRelease(colorSpaceRef)
    CGDataProviderRelease(dataRef)
    CGImageRelease(imageRef)
    return image
}

private fun createCGDataProvider(bitmap: Bitmap): CGDataProviderRef? {
    val byteSize = bitmap.computeByteSize()
    val pixels = bitmap.readPixels(bitmap.imageInfo, bitmap.rowBytes, 0, 0)
    if (pixels != null && bitmap.colorType == ColorType.ALPHA_8) {
        // 转换字节数组，将Alpha8转换成ARGB8888的数组
        val finalPixels = ByteArray(pixels.size * 4)
        for (i in pixels.indices) {
            finalPixels[i * 4] = 0 // R
            finalPixels[i * 4 + 1] = 0 // G
            finalPixels[i * 4 + 2] = 0 // B
            finalPixels[i * 4 + 3] = pixels[i] // A
        }
        //TODO: ginsengguan releaseData
        return CGDataProviderCreateWithData(
            null,
            finalPixels.toCValues(),
            finalPixels.size.toULong(),
            null
        )
    } else {
        //TODO: ginsengguan releaseData
        return CGDataProviderCreateWithData(
            null,
            pixels?.toCValues(),
            byteSize.toULong(),
            null
        )
    }
}

fun Bitmap.toCGBitmapInfo(): CGBitmapInfo? {
    return when (this.colorType) {
        ColorType.RGB_565 -> computeCgAlphaInfoRgba(this.alphaType)
        ColorType.RGBA_8888 -> computeCgAlphaInfoRgba(this.alphaType)
        ColorType.BGRA_8888 -> computeCgAlphaInfoBgra(this.alphaType)
        ColorType.ARGB_4444 -> computeCgAlphaInfo4444(this.alphaType)
        // 如果是Alpha_8类型，则不需要处理Alpha
        ColorType.ALPHA_8 -> computeCgAlphaInfoRgba(this.alphaType)
        else -> null
    }
}