import { window } from '@kit.ArkUI';
import { ComponentLifecycle, ComponentLifecycleObserver } from '../lifecycle/ComponentLifecycle';
import { Messenger } from '../messenger/Messenger';

export class WindowStageManager implements ComponentLifecycleObserver {
  private windowStage: window.WindowStage
  private messenger: Messenger
  private componentLifecycle: ComponentLifecycle
  private windowStageEventCallback: Callback<window.WindowStageEventType> = (event) => {
    this.messenger.send("compose.ui:WindowStage.onWindowStageEvent", this.eventToString(event))
  }

  constructor(windowStage: window.WindowStage, messenger: Messenger, componentLifecycle: ComponentLifecycle) {
    this.windowStage = windowStage
    this.messenger = messenger
    this.componentLifecycle = componentLifecycle
    this.componentLifecycle.addObserver(this);
  }

  aboutToAppear(): void {
    this.windowStage.on("windowStageEvent", this.windowStageEventCallback)
  }

  aboutToDisappear(): void {
    this.windowStage.off("windowStageEvent", this.windowStageEventCallback)
  }

  private eventToString(event: window.WindowStageEventType): string {
    switch (event) {
      case window.WindowStageEventType.SHOWN:
        return "SHOWN";
      case window.WindowStageEventType.ACTIVE:
        return "ACTIVE";
      case window.WindowStageEventType.INACTIVE:
        return "INACTIVE";
      case window.WindowStageEventType.HIDDEN:
        return "HIDDEN";
      case window.WindowStageEventType.RESUMED:
        return "RESUMED";
      case window.WindowStageEventType.PAUSED:
        return "PAUSED";
    }
    return "UNKNOWN"
  }
}