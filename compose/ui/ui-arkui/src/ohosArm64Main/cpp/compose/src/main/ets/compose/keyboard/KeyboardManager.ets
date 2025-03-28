import { common } from '@kit.AbilityKit'
import { InternalArkUIViewController } from 'libcompose_arkui_utils.so'
import { KeyboardStatusThrottle } from '../KeyboardStatusThrottle'

export class KeyboardManager {
  private context: common.UIAbilityContext
  private controller: InternalArkUIViewController
  // 鸿蒙通知有bug，键盘打开时，会从SHOW->HIDE->SHOW，为避免频繁通知，使用节流处理
  private keyboardStatusThrottle = new KeyboardStatusThrottle((keyboardHeight) => {
    this.controller.onKeyboardShow(keyboardHeight)
  }, () => {
    this.controller.onKeyboardHide()
  });
  private keyboardHeightChangeCallback: Callback<number> = (height) => {
    if (height > 0) {
      this.keyboardStatusThrottle.onKeyboardShow(height)
    } else {
      this.keyboardStatusThrottle.onKeyboardHide()
    }
  }

  constructor(context: common.UIAbilityContext, controller: InternalArkUIViewController) {
    this.context = context
    this.controller = controller
  }

  aboutToAppear() {
    this.context.windowStage.getMainWindow().then((window) => {
      window.on("keyboardHeightChange", this.keyboardHeightChangeCallback)
    })
  }

  aboutToDisappear() {
    this.context.windowStage.getMainWindow().then((window) => {
      window.off("keyboardHeightChange", this.keyboardHeightChangeCallback)
    })
  }
}