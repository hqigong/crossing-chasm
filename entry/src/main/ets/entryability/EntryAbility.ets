import { AbilityConstant, ConfigurationConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';

import { connection } from '@kit.NetworkKit';
import { BusinessError } from '@kit.BasicServicesKit';


const DOMAIN = 0x0000;

export default class EntryAbility extends UIAbility {
	netCon : connection.NetConnection = connection.createNetConnection();

  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    try {
      this.context.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_NOT_SET);
    } catch (err) {
      hilog.error(DOMAIN, 'testTag', 'Failed to set colorMode. Cause: %{public}s', JSON.stringify(err));
    }
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onCreate');
  }

  onDestroy(): void {
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onDestroy');
  }


  onWindowStageCreate(windowStage: window.WindowStage): void {
    // Main window is created, set main page for this ability
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        hilog.error(DOMAIN, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err));
        return;
      }
      hilog.info(DOMAIN, 'testTag', 'Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy(): void {
    // Main window is destroyed, release UI related resources
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {

		this.netCon.on('netAvailable', () => {
			AppStorage.setOrCreate('netAvailable', true);
		})

		// 先使用on接口订阅网络不可用事件。
		this.netCon.on('netUnavailable', () => {
			AppStorage.setOrCreate('netAvailable', false);
			console.info("Succeeded to get unavailable net event");
		});

		// 注册网络状态变化事件。此接口要在调用on后调用。
		this.netCon.register((error: BusinessError) => {
			console.error(JSON.stringify(error));
		});

    // Ability has brought to foreground
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onForeground');
  }

  onBackground(): void {
		// 使用unregister接口取消订阅网络不可用事件。
		this.netCon.unregister((error: BusinessError) => {
			console.error(JSON.stringify(error));
		});

    // Ability has back to background
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onBackground');
  }
}
