import { Course } from '../model/DataModels';
import { MockData } from '../utils/Constants';
import { CourseCard } from '../components/CourseCard';

@Component
export struct CourseList {
  @Prop courses: Course[]

  build() {
    Column() {
      Row() {
        Text($r('app.string.course_title'))
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.text_primary'))
        Blank()
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 12, bottom: 8 })
      .backgroundColor(Color.White)

      this.FilterBar()

      Scroll() {
        Column() {
          ForEach(this.courses, (course: Course) => {
            CourseCard({ course: course, isContinue: false })
          }, (course: Course) => course.id.toString())
        }
        .width('100%')
        .padding({ top: 8, bottom: 16 })
      }
      .scrollable(ScrollDirection.Vertical)
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
  }

  @Builder
  FilterBar() {
    Scroll() {
      Row() {
        ForEach(['全部', '数学', '语文', '英语', '物理', '化学', '生物'], (filter: string) => {
          Text(filter)
            .fontSize(13)
            .fontColor($r('app.color.text_secondary'))
            .padding({ left: 16, right: 16, top: 6, bottom: 6 })
            .backgroundColor(Color.White)
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })
            .margin({ right: 8 })
        })
      }
      .padding({ left: 20, right: 20, top: 10, bottom: 10 })
    }
    .scrollable(ScrollDirection.Horizontal)
    .width('100%')
    .scrollBarWidth(0)
  }
}
