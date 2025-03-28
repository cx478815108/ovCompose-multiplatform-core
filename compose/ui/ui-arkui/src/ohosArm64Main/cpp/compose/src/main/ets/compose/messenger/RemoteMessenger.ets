export interface RemoteMessenger {
  handle(type: string, message: string): string | null
}