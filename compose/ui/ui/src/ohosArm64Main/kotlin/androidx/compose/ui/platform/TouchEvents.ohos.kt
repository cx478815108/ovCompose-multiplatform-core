package androidx.compose.ui.platform

import androidx.compose.ui.ExperimentalComposeUiApi
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.input.pointer.HistoricalChange
import androidx.compose.ui.input.pointer.PointerEventType
import androidx.compose.ui.input.pointer.PointerId
import androidx.compose.ui.input.pointer.PointerType
import androidx.compose.ui.platform.ohos.OhosNativeTouchEvent
import androidx.compose.ui.platform.ohos.OhosNativeTouchHistoricalPoint
import androidx.compose.ui.platform.ohos.OhosNativeTouchObject
import androidx.compose.ui.platform.ohos.ohos_native_touch_get_changed_touch_object_at_index
import androidx.compose.ui.platform.ohos.ohos_native_touch_get_historycal_point_at_index
import androidx.compose.ui.scene.ComposeScenePointer
import kotlinx.cinterop.CPointer
import kotlinx.cinterop.ExperimentalForeignApi
import kotlinx.cinterop.pointed

/*
by kraushcen : 下面的注释不要删除
iOS 历史点位信息测试 可以发现 iOS 的 coalescedTouchesForTouch(currentTouch) 返回的数据中，最后一个数组的 touch 就是传入的 currentTouch
因此 1.6.1 版本的 ComposeSceneMediator.uikit 的 UIEvent.historicalChangesForTouch 会 drop 掉最后一个重复的数据也就是时间戳是相同的数据
理论上华为的 历史点位信息和传入 ComposeScence 的点位信息要排除重复的时间戳 (a 和 e 其实是重复的)
下面是 iOS 的历史点位信息
[Touch] touchPoint:{82, 458.33332824707031} timeStamp:151675.4229810833  a
[Touch] coalescedtouchPoint:{82, 458.33332824707031} timeStamp:151675.4104780833  b
[Touch] coalescedtouchPoint:{82, 458.33332824707031} timeStamp:151675.4146450833  c
[Touch] coalescedtouchPoint:{82, 458.33332824707031} timeStamp:151675.4188130833  d
[Touch] coalescedtouchPoint:{82, 458.33332824707031} timeStamp:151675.4229810833  e

[Touch] event timeStamp:151675.4396510833 a1
[Touch] touchPoint:{98.333328247070312, 398} timeStamp:151675.4396510833          b1
[Touch] coalescedtouchPoint:{98.333328247070312, 398} timeStamp:151675.4271490833 c1
[Touch] coalescedtouchPoint:{98.333328247070312, 398} timeStamp:151675.4313160833 d1
[Touch] coalescedtouchPoint:{98.333328247070312, 398} timeStamp:151675.4354830833 e1
[Touch] coalescedtouchPoint:{98.333328247070312, 398} timeStamp:151675.4396510833 f1

下面是华为 60hz 的点位信息测试结果
[Touch] JS touchItem.x:544 item.y:1723.4999999999998
[Touch] JS HistoricalPoints touchItem.x:543 item.y:1720.5 timeStamp:805572050918000
[Touch] JS HistoricalPoints touchItem.x:543 item.y:1720.5 timeStamp:805572050918000
[Touch] JS HistoricalPoints touchItem.x:543 item.y:1720.5 timeStamp:805572050918000
[Touch] JS touchItem.x:543 item.y:1717.5 timeStamp:805572052875011
[Touch] JS HistoricalPoints touchItem.x:550 item.y:1676.5 timeStamp:805572065256000
[Touch] JS HistoricalPoints touchItem.x:550 item.y:1676.5 timeStamp:805572065256000
[Touch] JS touchItem.x:563 item.y:1605.5 timeStamp:                 805572069407925
[Touch] JS HistoricalPoints touchItem.x:599 item.y:1453.5 timeStamp:805572079952000
[Touch] JS HistoricalPoints touchItem.x:599 item.y:1453.5 timeStamp:805572079952000
[Touch] JS touchItem.x:631 item.y:1336.5 timeStamp:805572085940889
[Touch] JS HistoricalPoints touchItem.x:659 item.y:1215.5 timeStamp:805572094133000
[Touch] JS HistoricalPoints touchItem.x:659 item.y:1215.5 timeStamp:805572094133000

安卓的时间戳测试

[Fling] VelocityTracker addPosition:time:80899299758
[Fling] VelocityTracker addPosition:time:805572094133000
[Fling] VelocityTracker addPosition:time:191440843 position:Offset(495.0, 1015.0)
[Fling] VelocityTracker addPosition:time:191440852 position:Offset(496.0, 984.0)
[Fling] VelocityTracker addPosition:time:191440861 position:Offset(495.0, 948.0)
[Fling] VelocityTracker addPosition:time:191440869 position:Offset(492.0, 905.0)
[Fling] VelocityTracker addPosition:time:191440877 position:Offset(486.0, 862.0)
[Fling] VelocityTracker addPosition:time:191440886 position:Offset(478.0, 824.0)
[Fling] VelocityTracker addPosition:time:191440894 position:Offset(468.0, 777.0)
[Fling] VelocityTracker addPosition:time:191440903 position:Offset(458.0, 737.0)
[Fling] VelocityTracker addPosition:time:191440913 position:Offset(446.0, 699.0)
* */

private fun Int.isPressed(): Boolean {
    return when (this) {
        0 -> true // TouchType.Down
        2 -> true // PointerEventType.Move
        else -> false
    }
}

private val staticPointId = PointerId(0)

@OptIn(ExperimentalForeignApi::class, ExperimentalComposeUiApi::class)
private fun CPointer<OhosNativeTouchObject>.asSingleComposeScenePointer(
    nativeTouchObject: CPointer<OhosNativeTouchEvent>,
    density: Float
): ComposeScenePointer {
    val nativeRef = this.pointed
    return ComposeScenePointer(
        id = PointerId(nativeRef.id.toLong()), // 多指场景下手指id标识
        position = Offset(
            (nativeRef.x * density),
            (nativeRef.y * density)
        ),
        pressed = nativeRef.touchType.isPressed(),
        type = PointerType.Touch,
        pressure = 1.0f,
        historical = nativeTouchObject.createHistoricalChanges(density)
    )
}

@OptIn(ExperimentalForeignApi::class, ExperimentalComposeUiApi::class)
private fun CPointer<OhosNativeTouchHistoricalPoint>.asHistoricalChange(density: Float): HistoricalChange? {
    val nativeRef = this.pointed
    val nativeTouchObject = nativeRef.touchObject?.pointed ?: return null
    return HistoricalChange(
        uptimeMillis = nativeRef.timestamp,
        position = Offset(nativeTouchObject.x * density, nativeTouchObject.y * density)
    )
}


@OptIn(ExperimentalForeignApi::class, ExperimentalComposeUiApi::class)
private fun CPointer<OhosNativeTouchEvent>.createHistoricalChanges(density: Float): List<HistoricalChange> {
    val historicalPointCount = this.pointed.historicalPointsCount
    if (historicalPointCount == 0) return emptyList()

    val result = mutableListOf<HistoricalChange>()
    for (i in 0 until historicalPointCount) {
        val nativeHistoricalPoint =
            ohos_native_touch_get_historycal_point_at_index(this, i) ?: continue
        val historicalChange = nativeHistoricalPoint.asHistoricalChange(density) ?: continue
        result.add(historicalChange)
    }
    return result
}

@OptIn(ExperimentalForeignApi::class, ExperimentalComposeUiApi::class)
internal fun CPointer<OhosNativeTouchEvent>.createPointersByChangedTouches(density: Float): List<ComposeScenePointer> {
    val changedTouchesCount = this.pointed.changedTouchesCount
    if (changedTouchesCount <= 0) {
        return emptyList()
    }

    val result = mutableListOf<ComposeScenePointer>()
    for (i in 0 until changedTouchesCount) {
        val changedTouchObject =
            ohos_native_touch_get_changed_touch_object_at_index(this, i) ?: continue
        val pointer = changedTouchObject.asSingleComposeScenePointer(this, density)
        result.add(pointer)
    }
    return result
}


@OptIn(ExperimentalForeignApi::class)
internal fun CPointer<OhosNativeTouchEvent>.pointerEventType(): PointerEventType {
    return when (this.pointed.touchType) {
        0 -> PointerEventType.Press // TouchType.Down
        1 -> PointerEventType.Release // Up
        2 -> PointerEventType.Move // Move
        3 -> PointerEventType.Release  // Cancel
        else -> PointerEventType.Unknown
    }
}
