import { Messenger } from "../messenger/Messenger";

export class BackHandler {
  private messenger: Messenger
  private onBackPressed: () => boolean

  constructor(messenger: Messenger, onBackPressed: () => boolean) {
    this.messenger = messenger
    this.onBackPressed = onBackPressed
    this.messenger.onReceive("compose.ui.BackHandler:onBackPressed", () => {
      if (this.onBackPressed()) {
        return "true"
      } else {
        return "false"
      }
    })
  }
}