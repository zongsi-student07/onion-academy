import { Course } from '../model/DataModels';

@Component
export struct CourseCard {
  @Prop course: Course
  isContinue: boolean

  build() {
    Column() {
      if (this.isContinue) {
        this.ContinueCard()
      } else {
        this.DefaultCard()
      }
    }
    .width('94%')
    .backgroundColor(Color.White)
    .borderRadius(16)
    .margin({ top: 8 })
    .shadow({ radius: 6, color: 'rgba(0,0,0,0.04)', offsetY: 2 })
    .onClick(() => {
      router.pushUrl({ url: 'pages/CourseDetail' })
    })
  }

  @Builder
  DefaultCard() {
    Row() {
      Column() {
        Text('📹')
          .fontSize(32)
      }
      .width(80)
      .height(80)
      .backgroundColor('#F0F4FF')
      .borderRadius(12)
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)

      Column() {
        Text(this.course.title)
          .fontSize(16)
          .fontWeight(FontWeight.SemiBold)
          .fontColor($r('app.color.text_primary'))
          .lineHeight(22)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(this.course.description)
          .fontSize(13)
          .fontColor($r('app.color.text_light'))
          .lineHeight(18)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .margin({ top: 4 })

        Row() {
          Text(`${this.course.videoCount}节视频课`)
            .fontSize(11)
            .fontColor($r('app.color.text_light'))
          Text('·')
            .fontSize(11)
            .fontColor($r('app.color.divider'))
            .margin({ left: 4, right: 4 })
          Text(this.course.duration)
            .fontSize(11)
            .fontColor($r('app.color.text_light'))
        }
        .margin({ top: 6 })
      }
      .layoutWeight(1)
      .margin({ left: 12 })

      if (this.course.progress > 0) {
        Column() {
          Text(`${this.course.progress}%`)
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.primary'))

          Progress({ value: this.course.progress, total: 100, type: ProgressType.Linear })
            .width(40)
            .height(4)
            .color($r('app.color.primary'))
            .backgroundColor($r('app.color.divider'))
            .borderRadius(2)
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Center)
      }
    }
    .width('100%')
    .padding(14)
  }

  @Builder
  ContinueCard() {
    Row() {
      Column() {
        Text('▶')
          .fontSize(24)
          .fontColor(Color.White)
      }
      .width(72)
      .height(72)
      .backgroundColor($r('app.color.primary'))
      .borderRadius(12)
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)

      Column() {
        Text(this.course.title)
          .fontSize(16)
          .fontWeight(FontWeight.SemiBold)
          .fontColor($r('app.color.text_primary'))

        Row() {
          Text('上次学到: 1.3 节')
            .fontSize(13)
            .fontColor($r('app.color.text_light'))
          Blank()
          Text($r('app.string.continue_learning'))
            .fontSize(13)
            .fontColor($r('app.color.primary'))
            .fontWeight(FontWeight.Medium)
        }
        .width('100%')
        .margin({ top: 6 })

        Progress({ value: this.course.progress, total: 100, type: ProgressType.Linear })
          .width('100%')
          .height(6)
          .color($r('app.color.primary'))
          .backgroundColor($r('app.color.divider'))
          .borderRadius(3)
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .margin({ left: 12 })
    }
    .width('100%')
    .padding(14)
  }
}
