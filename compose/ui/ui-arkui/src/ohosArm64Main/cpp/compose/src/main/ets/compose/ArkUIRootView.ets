import { FrameNode, NodeController, RenderNode, UIContext } from '@kit.ArkUI'
import { ArkUIView } from './ArkUIView'

export class ArkUIRootView extends NodeController {
  frameNode!: FrameNode
  rootNode!: RenderNode
  private context?: UIContext

  makeNode(uiContext: UIContext): FrameNode | null {
    this.context = uiContext
    this.frameNode = new FrameNode(uiContext)
    this.frameNode.commonAttribute.width('100%').height('100%').clip(true)
    return this.frameNode
  }

  buildView(name: string, parameter: Object): ArkUIView | null {
    if (!this.context) {
      return null
    }
    let arkUIView = new ArkUIView(this.context, name, parameter)
    return arkUIView
  }

  insertSubView(arkUIView: ArkUIView, index: number): ArkUIView | null {
    // the arkui view position has not been specified, so translate it off screen to hide it.
    arkUIView.setTranslation(Number.MAX_VALUE, Number.MAX_VALUE)
    const previousSibling = this.frameNode.getChild(index - 1)
    this.frameNode.insertChildAfter(arkUIView, previousSibling)
    return arkUIView
  }

  removeSubView(view: ArkUIView) {
    this.frameNode.removeChild(view)
  }
}