import { UIAbility, AbilityConstant, Want } from '@kit.AbilityKit';
import { window } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    hilog.info(0x0000, 'OnionAcademy', 'Ability onCreate');
  }

  onDestroy(): void {
    hilog.info(0x0000, 'OnionAcademy', 'Ability onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    hilog.info(0x0000, 'OnionAcademy', 'onWindowStageCreate');
    windowStage.loadContent('pages/HomePage', (err) => {
      if (err.code) {
        hilog.error(0x0000, 'OnionAcademy', 'Failed to load content. Cause: %{public}s', JSON.stringify(err));
        return;
      }
      hilog.info(0x0000, 'OnionAcademy', 'Succeeded in loading content.');
    });
  }

  onWindowStageDestroy(): void {
    hilog.info(0x0000, 'OnionAcademy', 'onWindowStageDestroy');
  }

  onForeground(): void {
    hilog.info(0x0000, 'OnionAcademy', 'onForeground');
  }

  onBackground(): void {
    hilog.info(0x0000, 'OnionAcademy', 'onBackground');
  }
}
