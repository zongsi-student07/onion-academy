@Entry
@Component
struct VideoPlayer {
  @State isPlaying: boolean = false;
  @State currentTime: string = '00:00';
  @State totalDuration: string = '45:00';
  @State progress: number = 0;
  @State isFavorite: boolean = false;
  @State showControls: boolean = true;

  private timerId: number = -1;

  build() {
    Column() {
      this.VideoArea()
      this.ChapterInfo()
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Black)
  }

  @Builder
  VideoArea() {
    Column() {
      Column() {
        Text('▶')
          .fontSize(64)
          .fontColor('rgba(255,255,255,0.8)')
      }
      .width(80)
      .height(80)
      .borderRadius(40)
      .backgroundColor('rgba(0,0,0,0.3)')
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .onClick(() => {
        this.isPlaying = !this.isPlaying
      })

      if (this.showControls) {
        Column() {
          Slider({
            value: this.progress,
            min: 0,
            max: 100,
            step: 1,
            style: SliderStyle.OutSet
          })
            .width('90%')
            .trackThickness(3)
            .blockColor(Color.White)
            .selectedColor($r('app.color.primary'))
            .onChange((value: number) => {
              this.progress = value
            })

          Row() {
            Text(this.currentTime)
              .fontSize(12)
              .fontColor(Color.White)
            Blank()
            Text(this.totalDuration)
              .fontSize(12)
              .fontColor(Color.White)
          }
          .width('90%')
          .margin({ top: 4 })
        }
        .width('100%')
        .position({ bottom: 20 })
      }
    }
    .width('100%')
    .aspectRatio(16 / 9)
    .backgroundColor('#1A1A2E')
    .justifyContent(FlexAlign.End)
    .alignItems(HorizontalAlign.Center)
    .onClick(() => {
      this.showControls = !this.showControls
    })
  }

  @Builder
  ChapterInfo() {
    Column() {
      Row() {
        Column() {
          Text('1.1 函数的概念与性质')
            .fontSize(16)
            .fontWeight(FontWeight.SemiBold)
            .fontColor(Color.White)

          Text('数学 · 基础篇')
            .fontSize(13)
            .fontColor('rgba(255,255,255,0.6)')
            .margin({ top: 4 })
        }
        .layoutWeight(1)

        Text(this.isFavorite ? '❤️' : '🤍')
          .fontSize(24)
          .onClick(() => {
            this.isFavorite = !this.isFavorite
          })
      }
      .width('100%')
      .padding(16)

      Row() {
        this.ActionButton('⏪', '后退10秒')
        this.ActionButton('⏸', '暂停')
        this.ActionButton('⏩', '快进10秒')
        this.ActionButton('📝', '笔记')
      }
      .width('100%')
      .padding({ left: 20, right: 20 })
      .justifyContent(FlexAlign.SpaceAround)

      Row() {
        this.ChapterItem('上一节', false)
        this.ChapterItem('下一节', true)
      }
      .width('100%')
      .padding(16)
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width('100%')
    .layoutWeight(1)
    .backgroundColor('#12121E')
    .borderRadius({ topLeft: 20, topRight: 20 })
  }

  @Builder
  ActionButton(icon: string, label: string) {
    Column() {
      Text(icon)
        .fontSize(28)
      Text(label)
        .fontSize(11)
        .fontColor('rgba(255,255,255,0.6)')
        .margin({ top: 4 })
    }
    .alignItems(HorizontalAlign.Center)
    .onClick(() => {})
  }

  @Builder
  ChapterItem(label: string, isPrimary: boolean) {
    Text(label)
      .fontSize(14)
      .fontColor(isPrimary ? Color.White : 'rgba(255,255,255,0.7)')
      .padding({ left: 20, right: 20, top: 8, bottom: 8 })
      .backgroundColor(isPrimary ? $r('app.color.primary') : 'rgba(255,255,255,0.1)')
      .borderRadius(18)
      .onClick(() => {})
  }
}
