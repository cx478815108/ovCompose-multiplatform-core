package androidx.compose.ui.platform.v2

import androidx.compose.runtime.EnableIosRenderLayerV2
import androidx.compose.ui.geometry.MutableRect
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.geometry.boundingRect
import androidx.compose.ui.geometry.toRect
import androidx.compose.ui.graphics.Canvas
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.CompositingStrategy
import androidx.compose.ui.graphics.DefaultCameraDistance
import androidx.compose.ui.graphics.DefaultShadowColor
import androidx.compose.ui.graphics.Fields
import androidx.compose.ui.graphics.GraphicsLayerScope
import androidx.compose.ui.graphics.Matrix
import androidx.compose.ui.graphics.Outline
import androidx.compose.ui.graphics.Paint
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.graphics.RenderEffect
import androidx.compose.ui.graphics.ReusableGraphicsLayerScope
import androidx.compose.ui.graphics.TransformOrigin
import androidx.compose.ui.graphics.alphaMultiplier
import androidx.compose.ui.node.OwnedLayer
import androidx.compose.ui.platform.OutlineCache
import androidx.compose.ui.platform.invertTo
import androidx.compose.ui.platform.isInOutline
import androidx.compose.ui.toCGRect
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.toSize
import kotlinx.cinterop.copy
import kotlinx.cinterop.readValue
import kotlinx.cinterop.useContents
import platform.CoreFoundation.CFRelease
import platform.CoreGraphics.CGColorCreateSRGB
import platform.CoreGraphics.CGPathCreateWithRect
import platform.CoreGraphics.CGPathCreateWithRoundedRect
import platform.CoreGraphics.CGPathRef
import platform.CoreGraphics.CGPointMake
import platform.CoreGraphics.CGRectMake
import platform.CoreGraphics.CGSizeMake
import platform.QuartzCore.CALayer
import platform.QuartzCore.CATransaction
import platform.QuartzCore.CATransform3DIdentity
import platform.UIKit.UILabel
import platform.UIKit.UIView
import kotlin.math.abs
import kotlin.math.max

private var lastId = 0
private const val DEBUG = false

interface IOSNativeCanvas: Canvas {

    val layer: CALayer

    fun onPreDraw()

    fun onPostDraw()

    fun clipRoundRect(rect: RoundRect)

    fun updateLayerProperty(
        scope: GraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density
    )
}

var layerBackedCanvasFactory: (() -> IOSNativeCanvas)? = null

internal class UIViewLayer(
    private var density: Density,
    private val invalidateParentLayer: () -> Unit,
    private val drawBlock: (Canvas) -> Unit,
    private val onDestroy: () -> Unit = {},
    private val rootView: UIView
) : OwnedLayer {
    private val id = lastId++
    private var size = IntSize.Zero
    private var position = IntOffset(-1, -1)
    private var outlineCache =
        OutlineCache(density, size, RectangleShape, LayoutDirection.Ltr)
    // Internal for testing
    internal val matrix = Matrix()
    private val inverseMatrix: Matrix
        get() = Matrix().apply {
            matrix.invertTo(this)
        }

    private var isDestroyed = false

    private var transformOrigin: TransformOrigin = TransformOrigin.Center
    private var translationX: Float = 0f
    private var translationY: Float = 0f
    private var rotationX: Float = 0f
    private var rotationY: Float = 0f
    private var rotationZ: Float = 0f
    private var cameraDistance: Float = DefaultCameraDistance
    private var scaleX: Float = 1f
    private var scaleY: Float = 1f
    private var alpha: Float = 1f
    private var clip: Boolean = false
    private var renderEffect: RenderEffect? = null
    private var shadowElevation: Float = 0f
    private var ambientShadowColor: Color = DefaultShadowColor
    private var spotShadowColor: Color = DefaultShadowColor
    private var compositingStrategy: CompositingStrategy = CompositingStrategy.Auto

    val view: UIView = UIView()

    val canvas = layerBackedCanvasFactory!!.invoke()

    private var isInvalidated = true

    init {
        this.view.userInteractionEnabled = false
        this.view.layer.masksToBounds = true

        this.view.layer.addSublayer(canvas.layer)

        if (DEBUG) setupDebugView()
    }

    private fun setupDebugView() {
        val idLabel = UILabel()
        idLabel.text = "$id"
        idLabel.font = idLabel.font.fontWithSize(8.0)
        idLabel.sizeToFit()
        this.view.addSubview(idLabel)
    }

    override fun destroy() {
        isDestroyed = true
        withNoTransactions {
            this.view.removeFromSuperview()
        }
        onDestroy()
    }

    override fun reuseLayer(drawBlock: (Canvas) -> Unit, invalidateParentLayer: () -> Unit) {
        // TODO: in destroy, call recycle, and reconfigure this layer to be ready to use here.
    }

    override fun resize(size: IntSize) {
        if (size != this.size) {
            this.size = size
            outlineCache.size = size

            val layerWidth = (size.width / Density.density).toDouble()
            val layerHeight = (size.height / Density.density).toDouble()
            withNoTransactions {
                // IMPORTANT: set bounds instead of frame to work with transform3D properly.
                // Frame should be ignored when transform is applied.
                // Likely, we update the position of view by updating its center property.
                view.setBounds(CGRectMake(0.0, 0.0, layerWidth, layerHeight))
                // Updating frame of layer is meaningful, since we will always keep it not transformed.
                canvas.layer.setFrame(CGRectMake(0.0, 0.0, layerWidth, layerHeight))
            }
            updateLayerCenter()
            updateMatrix()
            invalidate()
        }
    }

    override fun move(position: IntOffset) {
        if (position != this.position) {
            this.position = position
            updateLayerCenter()

            invalidateParentLayer()
        }
    }

    private fun updateLayerCenter() {
        val centerX = transformOrigin.pivotFractionX * size.width
        val centerPositionX = ((position.x + centerX)  / density.density).toDouble()
        val centerY = transformOrigin.pivotFractionY * size.height
        val centerPositionY = ((position.y + centerY)/ density.density).toDouble()

        withNoTransactions {
            // IMPORTANT: updating the position of view with center rather than frame
            // to respect the transformation applied in [updateMatrix].
            view.setCenter(CGPointMake(centerPositionX, centerPositionY))
        }
    }

    override fun mapOffset(point: Offset, inverse: Boolean): Offset {
        return if (inverse) {
            inverseMatrix
        } else {
            matrix
        }.map(point)
    }

    override fun mapBounds(rect: MutableRect, inverse: Boolean) {
        if (inverse) {
            inverseMatrix
        } else {
            matrix
        }.map(rect)
    }

    override fun isInLayer(position: Offset): Boolean {
        if (!clip) {
            return true
        }

        val x = position.x
        val y = position.y
        if (outlineCache.shape === RectangleShape) {
            return 0f <= x && x < size.width && 0f <= y && y < size.height
        }

        return isInOutline(outlineCache.outline, x, y)
    }

    private var mutatedFields: Int = 0

    override fun updateLayerProperties(
        scope: ReusableGraphicsLayerScope,
        layoutDirection: LayoutDirection,
        density: Density,
    ) {
        val maybeChangedFields = scope.mutatedFields or mutatedFields
        if (this.transformOrigin != scope.transformOrigin) {
            this.transformOrigin = scope.transformOrigin
            // TODO: move this to updateMatrix together with the updating of anchorPoint
            //  after we properly handle the transitions on the out most draw call.
            updateLayerCenter()
        }
        this.translationX = scope.translationX
        this.translationY = scope.translationY
        this.rotationX = scope.rotationX
        this.rotationY = scope.rotationY
        this.rotationZ = scope.rotationZ
        this.cameraDistance = max(scope.cameraDistance, 0.001f)
        this.scaleX = scope.scaleX
        this.scaleY = scope.scaleY
        this.alpha = scope.alpha
        this.clip = scope.clip
        this.shadowElevation = scope.shadowElevation
        this.density = density
        this.renderEffect = scope.renderEffect
        this.ambientShadowColor = scope.ambientShadowColor
        this.spotShadowColor = scope.spotShadowColor
        this.compositingStrategy = scope.compositingStrategy
        outlineCache.shape = scope.shape
        outlineCache.layoutDirection = layoutDirection
        outlineCache.density = density
        if (maybeChangedFields and Fields.MatrixAffectingFields != 0) {
            updateMatrix()
        }
        mutatedFields = scope.mutatedFields

        this.view.alpha = scope.alpha.toDouble()
        updateShadow()
    }

    private fun updateMatrix() {
        val pivotX = transformOrigin.pivotFractionX * size.width
        val pivotY = transformOrigin.pivotFractionY * size.height

        matrix.reset()
        matrix.translate(x = -pivotX, y = -pivotY)
        matrix *= Matrix().apply {
            rotateZ(rotationZ)
            rotateY(rotationY)
            rotateX(rotationX)
            scale(scaleX, scaleY)
        }

        var transform = CATransform3DIdentity.readValue()
            .rotateZ(rotationZ)
            .rotateY(rotationY)
            .rotateX(rotationX)
            .scale(scaleX, scaleY)

        // Perspective transform should be applied only in case of rotations to avoid
        // multiply application in hierarchies.
        // See Android's frameworks/base/libs/hwui/RenderProperties.cpp for reference
        if (!rotationX.isZero() || !rotationY.isZero()) {
            // The camera location is passed in inches, set in pt
            val depth = cameraDistance * 72f
            val value = -1f / depth
            matrix *= Matrix().apply {
                this[2, 3] = value
            }

            transform *= CATransform3DIdentity.readValue().copy { m34 = value.toDouble() }
        }
        matrix *= Matrix().apply {
            translate(x = pivotX + translationX, y = pivotY + translationY)
        }

        transform = transform.translate(
            translationX / density.density,
            translationY / density.density
        )

        // Third column and row are irrelevant for 2D space.
        // Zeroing required to get correct inverse transformation matrix.
        matrix[2, 0] = 0f
        matrix[2, 1] = 0f
        matrix[2, 3] = 0f
        matrix[0, 2] = 0f
        matrix[1, 2] = 0f
        matrix[3, 2] = 0f

        transform = transform.copy {
            m31 = 0.0
            m32 = 0.0
            m34 = 0.0
            m13 = 0.0
            m23 = 0.0
            m43 = 0.0
        }

        this.view.layer.anchorPoint = CGPointMake(
            transformOrigin.pivotFractionX.toDouble(),
            transformOrigin.pivotFractionY.toDouble()
        )

        this.view.setTransform3D(transform)
    }

    override fun invalidate() {
        if (!isDestroyed && !isInvalidated) {
            isInvalidated = true
            invalidateParentLayer()
        }
    }

    override fun drawLayer(canvas: Canvas) {
        if (isInvalidated) {
            isInvalidated = false
            val bounds = size.toSize().toRect()
            this.canvas.onPreDraw()
            performDrawLayer(this.canvas, bounds)
            this.canvas.onPostDraw()
        }
    }

    override fun transform(matrix: Matrix) {
        matrix.timesAssign(this.matrix)
    }

    override fun inverseTransform(matrix: Matrix) {
        matrix.timesAssign(inverseMatrix)
    }

    private fun performDrawLayer(canvas: IOSNativeCanvas, bounds: Rect) {
        if (alpha > 0) {
            if (clip) {
                canvas.save()
                when (val outline = outlineCache.outline) {
                    is Outline.Rectangle -> canvas.clipRect(outline.rect)
                    is Outline.Rounded -> canvas.clipRoundRect(outline.roundRect)
                    is Outline.Generic -> canvas.clipPath(outline.path)
                }
            }

            val currentRenderEffect = renderEffect
            val requiresLayer =
                (alpha < 1 && compositingStrategy != CompositingStrategy.ModulateAlpha) ||
                        currentRenderEffect != null ||
                        compositingStrategy == CompositingStrategy.Offscreen
            if (requiresLayer) {
                canvas.saveLayer(
                    bounds,
                    Paint().apply {
                        alpha = this@UIViewLayer.alpha
                        asFrameworkPaint().imageFilter = currentRenderEffect?.asSkiaImageFilter()
                    }
                )
            } else {
                canvas.save()
            }
            if (!EnableIosRenderLayerV2) {
                canvas.alphaMultiplier = if (compositingStrategy == CompositingStrategy.ModulateAlpha) {
                    alpha
                } else {
                    1.0f
                }
            }

            drawBlock(canvas)
            canvas.restore()
            if (clip) {
                canvas.restore()
            }
        }
    }

    override fun updateDisplayList() = Unit

    private fun updateShadow() {
        if (shadowElevation > 0) {
            val density = density.density
            val path: CGPathRef? = when (val outline = outlineCache.outline) {
                is Outline.Rectangle -> CGPathCreateWithRect(
                    outline.rect.toCGRect(density.toDouble()),
                    null
                )

                is Outline.Rounded -> with(outline.roundRect) {
                    CGPathCreateWithRoundedRect(
                        boundingRect.toCGRect(density.toDouble()),
                        topLeftCornerRadius.x.toDouble() / density,
                        topLeftCornerRadius.y.toDouble() / density,
                        null
                    )
                }

                is Outline.Generic -> throw UnsupportedOperationException("Generic outline is not supported.")
                else -> return
            }

            view.layer.apply {
                shadowColor = CGColorCreateSRGB(
                    ambientShadowColor.red.toDouble(),
                    ambientShadowColor.green.toDouble(),
                    ambientShadowColor.blue.toDouble(),
                    ambientShadowColor.alpha.toDouble()
                )

                shadowPath = path
                shadowOffset = CGSizeMake(0.0, 0.0)
                shadowOpacity = 0.2f
                // Android & Skia calculate shadow according to the z position (i.e. elevation) of the view.
                // We mimic this behaviour with shadowRadius on iOS.
                shadowRadius = minOf(shadowElevation.toDouble() / density, 10.0)
            }

            CFRelease(path)
        } else {
            view.layer.shadowOpacity = 0f
        }
    }

    override fun setPlaced(isPlaced: Boolean) {
        this.view.setHidden(!isPlaced)
    }

    override fun updateParentLayer(layer: OwnedLayer?) {
        val superView = layer?.let { (it as UIViewLayer).view } ?: rootView
        if (superView == this.view.superview) {
            // Bring this view to the front to respect the drawing order.
            superView.bringSubviewToFront(this.view)
        } else {
            this.view.removeFromSuperview()
            superView.addSubview(this.view)
        }
    }

    override fun updateTextLayer(textLayer: Any?, position: Offset, size: IntSize) {
        if (textLayer !is CALayer) return

        // TODO: Called on draw.
        //  May be inefficient to update frame on every draw. Need reconsideration.
        textLayer.frame = CGRectMake(
            position.x.toDouble() / density.density,
            position.y.toDouble() / density.density,
            size.width.toDouble() / density.density,
            size.height.toDouble() / density.density
        )

        if (textLayer.superlayer == this.view.layer) return
        textLayer.removeFromSuperlayer()
        this.view.layer.addSublayer(textLayer)
    }

    override fun toString(): String {
        return "UIViewLayer(@$id)"
    }
}

// Copy from Android's frameworks/base/libs/hwui/utils/MathUtils.h
private const val NON_ZERO_EPSILON = 0.001f
private inline fun Float.isZero(): Boolean = abs(this) <= NON_ZERO_EPSILON

// TODO
internal val Density = Density(3.0f)

private inline fun withNoTransactions(block: () -> Unit) {
    CATransaction.begin()
    CATransaction.setDisableActions(true)
    block()
    CATransaction.commit()
}

private fun UIView.toDebugString(): String {
    val center = center.useContents { x to y }
    val size = bounds.useContents { size.width to size.height }
    return "UIView(${center}, $size)"
}