import { Course, Chapter } from '../model/DataModels';
import { MockData } from '../utils/Constants';

@Entry
@Component
struct CourseDetail {
  @State course: Course = MockData.courses[0];
  @State chapters: Chapter[] = MockData.chapters;
  @State currentTab: number = 0;

  build() {
    Column() {
      this.CourseHeader()
      this.TabBar()
      if (this.currentTab === 0) {
        this.ChapterList()
      } else {
        this.CourseInfo()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
  }

  @Builder
  CourseHeader() {
    Column() {
      Row() {
        Image($r('app.media.icon'))
          .width(40)
          .height(40)
          .borderRadius(20)
        Blank()
        Text('···')
          .fontSize(24)
          .fontColor($r('app.color.text_secondary'))
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 8 })

      Column() {
        Text(this.course.title)
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .margin({ top: 16 })

        Text(this.course.description)
          .fontSize(14)
          .fontColor('rgba(255,255,255,0.8)')
          .margin({ top: 8 })
          .textAlign(TextAlign.Center)
          .lineHeight(20)

        Row() {
          Text(`${this.course.videoCount}节课`)
            .fontSize(13)
            .fontColor('rgba(255,255,255,0.9)')
          Text('|')
            .fontSize(13)
            .fontColor('rgba(255,255,255,0.5)')
            .margin({ left: 8, right: 8 })
          Text(this.course.duration)
            .fontSize(13)
            .fontColor('rgba(255,255,255,0.9)')
        }
        .margin({ top: 12 })
      }
      .width('100%')
      .padding({ bottom: 24 })
    }
    .width('100%')
    .padding({ top: 8 })
    .backgroundColor($r('app.color.secondary'))
    .borderRadius({ bottomLeft: 24, bottomRight: 24 })
  }

  @Builder
  TabBar() {
    Row() {
      ForEach(['章节', '详情'], (tab: string, index: number) => {
        Column() {
          Text(tab)
            .fontSize(15)
            .fontWeight(this.currentTab === index ? FontWeight.SemiBold : FontWeight.Regular)
            .fontColor(this.currentTab === index ? $r('app.color.text_primary') : $r('app.color.text_light'))
            .padding({ bottom: 8 })
          if (this.currentTab === index) {
            Divider()
              .width(24)
              .color($r('app.color.primary'))
              .strokeWidth(2)
          }
        }
        .layoutWeight(1)
        .onClick(() => {
          this.currentTab = index
        })
      })
    }
    .width('100%')
    .padding({ top: 12 })
    .backgroundColor(Color.White)
  }

  @Builder
  ChapterList() {
    Scroll() {
      Column() {
        ForEach(this.chapters, (chapter: Chapter) => {
          Row() {
            Column() {
              if (chapter.isCompleted) {
                Text('✓')
                  .fontSize(14)
                  .fontColor(Color.White)
              } else {
                Text((this.chapters.indexOf(chapter) + 1).toString())
                  .fontSize(14)
                  .fontColor($r('app.color.text_secondary'))
              }
            }
            .width(28)
            .height(28)
            .borderRadius(14)
            .backgroundColor(chapter.isCompleted ? $r('app.color.success') : $r('app.color.divider'))
            .alignItems(HorizontalAlign.Center)
            .justifyContent(FlexAlign.Center)

            Column() {
              Text(chapter.title)
                .fontSize(15)
                .fontColor($r('app.color.text_primary'))
                .width('100%')
              Text(chapter.duration)
                .fontSize(12)
                .fontColor($r('app.color.text_light'))
                .width('100%')
                .margin({ top: 2 })
            }
            .margin({ left: 12 })
            .layoutWeight(1)

            Text($r('app.string.start_learning'))
              .fontSize(12)
              .fontColor($r('app.color.primary'))
              .padding({ left: 12, right: 12, top: 4, bottom: 4 })
              .border({ width: 1, color: $r('app.color.primary') })
              .borderRadius(12)
              .onClick(() => {
                router.pushUrl({ url: 'pages/VideoPlayer' })
              })
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 12, bottom: 12 })
          .backgroundColor(Color.White)
          .margin({ top: 1 })
        }, (chapter: Chapter) => chapter.id.toString())
      }
      .width('100%')
    }
    .scrollable(ScrollDirection.Vertical)
    .width('100%')
  }

  @Builder
  CourseInfo() {
    Column() {
      Column() {
        Text('课程简介')
          .fontSize(16)
          .fontWeight(FontWeight.SemiBold)
          .fontColor($r('app.color.text_primary'))
          .width('100%')

        Text(this.course.description)
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .lineHeight(22)
          .width('100%')
          .margin({ top: 8 })

        Divider()
          .margin({ top: 16, bottom: 16 })

        Text('适合人群')
          .fontSize(16)
          .fontWeight(FontWeight.SemiBold)
          .fontColor($r('app.color.text_primary'))
          .width('100%')

        Text('初高中学生、备考学生、数学爱好者')
          .fontSize(14)
          .fontColor($r('app.color.text_secondary'))
          .width('100%')
          .margin({ top: 8 })
      }
      .width('100%')
      .padding(20)
      .backgroundColor(Color.White)
      .borderRadius(12)
      .margin({ left: 16, right: 16, top: 16 })
    }
    .width('100%')
  }
}
