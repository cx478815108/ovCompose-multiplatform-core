import { InternalArkUIViewController } from 'libcompose_arkui_utils.so';
import { RemoteMessenger } from './RemoteMessenger';

export interface Messenger {
  send(type: string, message: string): string | null

  onReceive(type: string, handler: (message: string) => string): void
}

export class MessengerImpl implements Messenger, RemoteMessenger {
  controller: InternalArkUIViewController | null = null
  private handlers: Map<string, (message: string) => string> = new Map();

  send(type: string, message: string): string | null {
    if (this.controller) {
      return this.controller.sendMessage(type, message)
    }
    return null
  }

  handle(type: string, message: string): string | null {
    const handler = this.handlers.get(type)
    if (handler) {
      return handler(message)
    }
    return null
  }

  onReceive(type: string, handler: (message: string) => string): void {
    this.handlers.set(type, handler);
  }
}