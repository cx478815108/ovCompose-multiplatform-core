// TODO: Gavin 2024/12/6 依赖 knoi
// import { registerSingleServiceProvider } from 'knoi';
import { HashMap } from '@kit.ArkTS'


export class ComposeSizeProxy {
  private sizeCache = new HashMap<string, Size>()
  private listeners = new HashMap<string, (width: number, height: number) => void>()

  constructor() {
    // TODO: Gavin 2024/12/6 依赖 knoi
    // registerSingleServiceProvider("IComposeSizeService", this)
  }

  public onComposeSizeChange(id: string, width: number, height: number) {
    this.sizeCache.set(id, { width: width, height: height })
    this.listeners.get(id)?.(width, height)
  }

  public registerSizeChange(id: string, callback: (width: number, height: number) => void) {
    this.listeners.set(id, callback)
  }

  public unregisterSizeChange(id: string) {
    this.listeners.remove(id)
  }

  public getComposeSize(id: string): Size {
    return this.sizeCache.get(id) || { width: 0, height: 0 }
  }
}

export default new ComposeSizeProxy()
