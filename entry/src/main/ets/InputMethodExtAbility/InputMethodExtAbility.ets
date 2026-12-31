import InputMethodExtensionAbility from '@ohos.InputMethodExtensionAbility';
import inputMethodEngine from '@ohos.inputMethodEngine';
import display from '@ohos.display';
import Want from '@ohos.app.ability.Want';

export default class InputMethodExtAbility extends InputMethodExtensionAbility {
  private inputMethodAbility: inputMethodEngine.InputMethodAbility = inputMethodEngine.getInputMethodAbility();
  private panel: inputMethodEngine.Panel | undefined = undefined;

  onCreate(want: Want): void {
    this.createKeyboardPanel();
  }

  private async createKeyboardPanel(): Promise<void> {
    try {
      let dis = display.getDefaultDisplaySync();
      let width = dis.width;
      let height = Math.floor(dis.height * 0.34);

      let panelInfo: inputMethodEngine.PanelInfo = {
        type: inputMethodEngine.PanelType.SOFT_KEYBOARD,
        flag: inputMethodEngine.PanelFlag.FLG_FIXED
      };

      this.panel = await this.inputMethodAbility.createPanel(this.context, panelInfo);
      await this.panel.resize(width, height);
      await this.panel.moveTo(0, dis.height - height);
      await this.panel.setUiContent('pages/KeyboardPage');
    } catch (err) {
      console.error('ReyoKB: فشل إنشاء لوحة المفاتيح', JSON.stringify(err));
    }
  }

  onDestroy(): void {
    if (this.panel) {
      this.inputMethodAbility.destroyPanel(this.panel);
    }
  }
}
