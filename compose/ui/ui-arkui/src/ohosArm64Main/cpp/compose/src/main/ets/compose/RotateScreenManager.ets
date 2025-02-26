import { window } from '@kit.ArkUI'

export class RotateScreenManager {
  private TAG = "RotateScreenManager"
  private ROTATE_ANIM_TIME = 600
  private timeoutId: number | undefined = undefined
  private callback: ScreenChangeCallback | undefined = undefined

  /**
   * 系统回调转屏开始通知
   * */
  private sysCallback: Callback<Size> = () => {
    console.log(this.TAG, "onScreenChangeStart～～～")
    // 转屏开始时结束上一次转屏
    this.notifyScreenChangeEnd()
    this.callback?.onScreenChangeStart()
    this.timeoutId = setTimeout(this.pendingCallback, this.ROTATE_ANIM_TIME)
  }

  /**
   * 自定义转屏结束通知
   * */
  private pendingCallback = () => {
    this.notifyScreenChangeEnd()
  }

  registerScreenChange(component: object, callback: ScreenChangeCallback) {
    this.callback = callback
    window.getLastWindow(getContext(component)).then((windowClass: window.Window) => {
      windowClass.on('windowSizeChange', this.sysCallback)
    })
  }

  unregisterScreenChange(component: object) {
    if (!this.sysCallback) {
      return
    }
    window.getLastWindow(getContext(component)).then((windowClass: window.Window) => {
      windowClass.off('windowSizeChange', () => this.sysCallback)
      this.notifyScreenChangeEnd()
      this.callback = undefined
    })
  }

  private notifyScreenChangeEnd() {
    if (this.timeoutId) {
      clearTimeout(this.timeoutId)
      this.timeoutId = undefined
      console.log(this.TAG, "onScreenChangeEnd～～～")
      this.callback?.onScreenChangeEnd()
    }
  }
}

export interface ScreenChangeCallback {
  onScreenChangeStart: () => void
  onScreenChangeEnd: () => void
}
