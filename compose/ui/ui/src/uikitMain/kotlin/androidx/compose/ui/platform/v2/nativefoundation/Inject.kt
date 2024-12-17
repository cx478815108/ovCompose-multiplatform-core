package androidx.compose.ui.platform.v2.nativefoundation

import androidx.compose.runtime.ComposeTabService
import androidx.compose.runtime.EnableIOSParagraph
import androidx.compose.runtime.EnableIosRenderLayerV2
import androidx.compose.runtime.Lock
import androidx.compose.runtime.LocksFactory
import androidx.compose.runtime.PlatformSynchronizedObject
import androidx.compose.runtime.locksFactory
import androidx.compose.ui.graphics.setNativePathFactory
import androidx.compose.ui.graphics.setNativeShaderFactory
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.IOSParagraph
import androidx.compose.ui.text.IOSParagraphIntrinsics
import androidx.compose.ui.text.Paragraph
import androidx.compose.ui.text.ParagraphIntrinsics
import androidx.compose.ui.text.Placeholder
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.platform.PlatformParagraphFactory
import androidx.compose.ui.text.platform.platformParagraphFactory
import androidx.compose.ui.uikit.utils.TMMNativeComposeTextSetShouldAsyncDecodeTextImage
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Density

private var didInject = false

internal fun injectForCompose() {

    if (didInject) return
    didInject = true

    /* 注入 iOS 平台的 Path */
    setNativePathFactory { NativePathImpl() }

    /* 注入 iOS 平台的 Shader */
    setNativeShaderFactory(NativeShaderFactoryImpl)

    /* 注入 iOS 平台的锁实现 */
    locksFactory = object : LocksFactory {
        override fun platformSynchronizedObject(): PlatformSynchronizedObject = NativeLockImpl()

        override fun reentrantLockObject(): Lock = NativeReentrantLockImpl()
    }

    val textAsyncDecode = ComposeTabService.textAsyncDecodeEnable
    TMMNativeComposeTextSetShouldAsyncDecodeTextImage(textAsyncDecode)

    /*注入 iOS 平台的 Paragraph */
    platformParagraphFactory = object : PlatformParagraphFactory {
        override fun createParagraph(
            intrinsics: ParagraphIntrinsics,
            maxLines: Int,
            ellipsis: Boolean,
            constraints: Constraints
        ): Paragraph? = if (EnableIosRenderLayerV2 && EnableIOSParagraph) IOSParagraph(
            intrinsics as IOSParagraphIntrinsics,
            maxLines,
            ellipsis,
            constraints
        ) else null

        override fun createParagraphIntrinsics(
            text: String,
            style: TextStyle,
            spanStyles: List<AnnotatedString.Range<SpanStyle>>,
            placeholders: List<AnnotatedString.Range<Placeholder>>,
            density: Density,
            fontFamilyResolver: FontFamily.Resolver
        ): ParagraphIntrinsics? =
            if (EnableIosRenderLayerV2 && EnableIOSParagraph) IOSParagraphIntrinsics(
                text,
                style,
                spanStyles,
                placeholders,
                density,
                fontFamilyResolver
            ) else null
    }
}