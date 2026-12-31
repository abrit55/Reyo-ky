import inputMethodEngine from '@ohos.inputMethodEngine';

@Entry
@Component
struct KeyboardPage {
  @State isArabic: boolean = true;
  @State isShift: boolean = false;
  @State isSymbols: boolean = false;

  private textInputClient: inputMethodEngine.InputClient | undefined = undefined;

  aboutToAppear(): void {
    let imeAbility = inputMethodEngine.getInputMethodAbility();
    imeAbility.on('inputStart', (kbController, textInputClient) => {
      this.textInputClient = textInputClient;
    });
  }

  private insertText(text: string): void {
    if (this.textInputClient) {
      this.textInputClient.insertText(text);
    }
  }

  private deleteBackward(): void {
    if (this.textInputClient) {
      this.textInputClient.deleteForward(1);
    }
  }

  private sendEnter(): void {
    if (this.textInputClient) {
      this.textInputClient.insertText('\n');
    }
  }

  private arRows: string[][] = [
    ['ض', 'ص', 'ث', 'ق', 'ف', 'غ', 'ع', 'ه', 'خ', 'ح', 'ج', 'د'],
    ['ش', 'س', 'ي', 'ب', 'ل', 'ا', 'ت', 'ن', 'م', 'ك', 'ط'],
    ['ئ', 'ء', 'ؤ', 'ر', 'لا', 'ى', 'ة', 'و', 'ز', 'ظ']
  ];

  private enRows: string[][] = [
    ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'],
    ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'],
    ['z', 'x', 'c', 'v', 'b', 'n', 'm']
  ];

  private symRows: string[][] = [
    ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'],
    ['@', '#', '$', '_', '&', '-', '+', '(', ')', '/'],
    ['*', '"', "'", ':', ';', '!', '?', '.', ',']
  ];

  private getCurrentRows(): string[][] {
    if (this.isSymbols) {
      return this.symRows;
    }
    return this.isArabic ? this.arRows : this.enRows;
  }

  build() {
    Column({ space: 6 }) {
      ForEach(this.getCurrentRows(), (row: string[]) => {
        Row({ space: 4 }) {
          ForEach(row, (key: string) => {
            let label = (!this.isArabic && !this.isSymbols && this.isShift)
              ? key.toUpperCase()
              : key;

            Button(label)
              .layoutWeight(1)
              .height(44)
              .fontSize(17)
              .fontColor('#FFFFFF')
              .backgroundColor('#16161D')
              .borderRadius(8)
              .padding(0)
              .onClick(() => {
                this.insertText(label);
              })
          })
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
      })

      Row({ space: 6 }) {
        Button(this.isSymbols ? 'ABC' : '123')
          .layoutWeight(1.4)
          .height(44)
          .fontSize(13)
          .fontColor('#D0D4FF')
          .backgroundColor('#232536')
          .borderRadius(8)
          .onClick(() => {
            this.isSymbols = !this.isSymbols;
          })

        Button(this.isArabic ? 'EN' : (this.isShift ? '⇧' : 'AR'))
          .layoutWeight(1.2)
          .height(44)
          .fontSize(13)
          .fontColor('#FFFFFF')
          .backgroundColor('#3A4AD9')
          .borderRadius(8)
          .onClick(() => {
            if (!this.isArabic && !this.isSymbols) {
              if (this.isShift) {
                this.isShift = false;
                this.isArabic = true;
              } else {
                this.isShift = true;
              }
            } else {
              this.isSymbols = false;
              this.isArabic = !this.isArabic;
            }
          })

        Button(this.isArabic ? 'مسافة' : 'Space')
          .layoutWeight(3.6)
          .height(44)
          .fontSize(14)
          .fontColor('#A0A4B8')
          .backgroundColor('#16161D')
          .borderRadius(8)
          .onClick(() => {
            this.insertText(' ');
          })

        Button('⌫')
          .layoutWeight(1.3)
          .height(44)
          .fontSize(16)
          .fontColor('#FF6B6B')
          .backgroundColor('#232536')
          .borderRadius(8)
          .onClick(() => {
            this.deleteBackward();
          })

        Button('↵')
          .layoutWeight(1.4)
          .height(44)
          .fontSize(18)
          .fontColor('#FFFFFF')
          .backgroundColor('#4C5FD5')
          .borderRadius(8)
          .onClick(() => {
            this.sendEnter();
          })
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .padding({ left: 6, right: 6, top: 8, bottom: 10 })
    .backgroundColor('#000000')
    .justifyContent(FlexAlign.End)
  }
}
