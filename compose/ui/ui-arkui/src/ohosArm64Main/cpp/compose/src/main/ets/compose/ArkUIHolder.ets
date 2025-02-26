import { ArkUIView } from './ArkUIView'

export type Holder = ArkUIView

@Builder
export function holderBuilder(holder: Holder) {
  ArkUIHolder({ holder: holder, builder: holder.builder, state: holder.parameter })
}

const EmptyObject: object = new Object()

@Component
export struct ArkUIHolder {
  @Require holder!: ArkUIView
  @Require @Provide("compose_args") @Watch("stateWatcher") state: object = EmptyObject
  @BuilderParam builder: (param: object) => void

  stateWatcher(name: string) {
    this.holder.updateComposeParameter(this.state)
  }

  aboutToAppear(): void {
    this.holder.arkUIParameterUpdater = parameter => {
      this.state = parameter
    }
  }

  aboutToDisappear(): void {
    this.holder.arkUIParameterUpdater = null
  }

  build() {
    Stack() {
      this.builder(this.state)
    }
    .gestureModifier(new PanGestureDetector(disallow => {
      this.holder.requestDisallowInterceptTouchEvent(disallow)
    }))
  }

  onMeasureSize(selfLayoutInfo: GeometryInfo, children: Measurable[], constraint: ConstraintSizeOptions): SizeResult {
      return children[0].measure(constraint)
  }
}

type RequestDisallowInterceptTouchEvent = (disallow: boolean) => void

class PanGestureDetector implements GestureModifier {
  private onRequestDisallowInterceptTouchEvent: RequestDisallowInterceptTouchEvent

  constructor(onRequestDisallowInterceptTouchEvent: RequestDisallowInterceptTouchEvent) {
    this.onRequestDisallowInterceptTouchEvent = onRequestDisallowInterceptTouchEvent
  }

  applyGesture(event: UIGestureEvent): void {
    this.applyPanGestureDetector(event, PanDirection.Horizontal)
    this.applyPanGestureDetector(event, PanDirection.Vertical)
  }

  // There are two gesture detectors, one low priority and one parallel.
  // When a child gesture detector recognizes successfully, the low priority one won't be triggered but
  // In that case, request parent to dispatch the subsequent touch event to us in the initial pass.
  applyPanGestureDetector(event: UIGestureEvent, direction: PanDirection): void {
    let detected = false
    event.addGesture(new PanGestureHandler({ direction: direction }).onActionStart(_ => {
      detected = true
    }))
    event.addParallelGesture(new PanGestureHandler({ direction: direction }).onActionStart(_ => {
      if (!detected) {
        this.onRequestDisallowInterceptTouchEvent(true)
      }
      detected = false
    }))
  }
}