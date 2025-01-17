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