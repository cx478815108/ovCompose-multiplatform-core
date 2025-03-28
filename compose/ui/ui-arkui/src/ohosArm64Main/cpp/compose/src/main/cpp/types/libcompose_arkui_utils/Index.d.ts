// TODO: Gavin 2025/3/13 naming ArkUIViewController
export declare interface ArkViewController {
  init(id: string, backRootView: any /*ArkUIRootView*/, foreRootView: any /*ArkUIRootView*/, touchableRootView: any /*ArkUIRootView*/): void

  initContext(context: any /*Context*/): void

  initUIContext(uiContext: any /*UIContext*/): void

  aboutToAppear(): void

  aboutToDisappear(): void

  onPageShow(): void

  onPageHide(): void

  onBackPress(): boolean

  dispatchTouchEvent(touchEvent: any /*TouchEvent*/, ignoreInteropView: boolean): boolean;

  onKeyboardShow(keyboardHeight: number): void

  onKeyboardHide(): void

  requestSyncRefresh(): number

  cancelSyncRefresh(refreshId: number)
}

export declare interface InternalArkUIViewController extends ArkViewController {
  /* 注入 ArkUI 侧的 Messenger, 给 Compose 侧调用 */
  initMessenger(messenger: /*Messenger*/ any)

  /* 向 Kotlin 发送消息 */
  sendMessage(type: string, message: string): string | null
}