// TODO: Gavin 2024/12/6 依赖 knoi
// import { registerSingleServiceProvider } from 'knoi';
import { Messenger } from './messenger/Messenger';


export class ComposeSizeProxy {
  private sizeCache: Size = { width: 0, height: 0 }
  private listener: ((width: number, height: number) => void) | null = null

  constructor(messenger: Messenger) {
    messenger.onReceive("compose.ui.ComposeSizeChange", (message) => this.onComposeSizeChange(message))
  }

  private onComposeSizeChange(message: string): string {
    let parts = message.split('#');
    if (parts.length === 2) {
      const width = parseInt(parts[0], 10);
      const height = parseInt(parts[1], 10);

      this.sizeCache = { width: width, height: height }
      this.listener?.(width, height)
      console.log("ComposeSizeProxy", "onComposeSizeChange width ", width, "height:", height)

    } else {
      console.error("Invalid input string format");
    }
    return ""
  }

  public registerSizeChange(callback: (width: number, height: number) => void) {
    this.listener = callback
  }

  public unregisterSizeChange() {
    this.listener = null
  }

  public getComposeSize(): Size {
    return this.sizeCache
  }
}
