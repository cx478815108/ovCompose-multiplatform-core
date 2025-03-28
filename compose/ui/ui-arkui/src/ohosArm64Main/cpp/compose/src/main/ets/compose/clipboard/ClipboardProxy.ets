import { Messenger } from '../messenger/Messenger';
import pasteboard from '@ohos.pasteboard';
import ComposeLogger from '../logger/ComposeLogger';

const TAG = "ClipboardProxy"

export class ClipboardProxy {
  private messenger: Messenger

  constructor(messenger: Messenger) {
    this.messenger = messenger
    this.messenger.onReceive("compose.ui.Clipboard:setText", (message) => this.setText(message));
    this.messenger.onReceive("compose.ui.Clipboard:getText", (message) => this.getText(message));
    this.messenger.onReceive("compose.ui.Clipboard:hasText", (message) => this.hasText(message));
  }

  private setText(message: string): string {
    const data = pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, message)
    pasteboard.getSystemPasteboard().setDataSync(data)
    return ""
  }

  private getText(message: string): string {
    try {
      return pasteboard.getSystemPasteboard().getDataSync().getPrimaryText()
    } catch (e) {
      ComposeLogger.e(TAG, "getText failed: " + e)
      return ""
    }
  }

  private hasText(message: string): string {
    return pasteboard.getSystemPasteboard().hasDataSync() ? "true" : "false"
  }
}