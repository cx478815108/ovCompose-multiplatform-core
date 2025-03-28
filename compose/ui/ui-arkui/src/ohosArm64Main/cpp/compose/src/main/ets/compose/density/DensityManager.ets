import { Messenger } from '../messenger/Messenger';

export class DensityManager {
  private messenger: Messenger

  constructor(messenger: Messenger) {
    this.messenger = messenger
    this.messenger.onReceive("compose.ui:Density.getDensity", () => this.getDensity())
  }

  private getDensity(): string {
    return vp2px(1).toString()
  }
}