package androidx.compose.ui.platform.v2.nativefoundation

import androidx.compose.runtime.EnableIOSParagraph
import androidx.compose.runtime.EnableIosRenderLayerV2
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
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Density

private var didInject = false

internal fun injectForCompose() {

    if (didInject) return
    didInject = true

    setNativePathFactory { NativePathImpl() }

    setNativeShaderFactory(NativeShaderFactoryImpl)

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
            fontFamilyResolver: FontFamily.Resolver,
            constraints: Constraints
        ): ParagraphIntrinsics? =
            if (EnableIosRenderLayerV2 && EnableIOSParagraph) IOSParagraphIntrinsics(
                text,
                style,
                spanStyles,
                placeholders,
                density,
                fontFamilyResolver,
                constraints
            ) else null

    }
}