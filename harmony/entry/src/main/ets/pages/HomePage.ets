import { Subject, Course } from '../model/DataModels';
import { MockData } from '../utils/Constants';
import { SubjectGrid } from '../components/SubjectGrid';
import { CourseCard } from '../components/CourseCard';

@Entry
@Component
struct HomePage {
  @State currentIndex: number = 0;
  @State subjects: Subject[] = MockData.subjects;
  @State courses: Course[] = MockData.courses;

  private tabs: string[] = ['首页', '课程', '练习', '我的'];

  build() {
    Column() {
      this.Header()
      if (this.currentIndex === 0) {
        this.HomeContent()
      } else if (this.currentIndex === 1) {
        CourseList({ courses: this.courses })
      } else if (this.currentIndex === 2) {
        ExercisePage()
      } else {
        ProfilePage()
      }
      this.BottomNav()
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
  }

  @Builder
  Header() {
    Row() {
      Text('洋葱学园')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_primary'))
      Blank()
      Image($r('app.media.icon'))
        .width(32)
        .height(32)
        .borderRadius(16)
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 12, bottom: 8 })
    .backgroundColor(Color.White)
  }

  @Builder
  HomeContent() {
    Scroll() {
      Column() {
        this.SearchBar()
        this.SubjectSection()
        this.ContinueSection()
        this.RecommendedSection()
      }
      .width('100%')
      .padding({ bottom: 16 })
    }
    .scrollable(ScrollDirection.Vertical)
    .width('100%')
  }

  @Builder
  SearchBar() {
    Row() {
      Text('🔍')
        .fontSize(18)
        .margin({ right: 8 })
      Text('搜索你想学的课程...')
        .fontSize(14)
        .fontColor($r('app.color.text_light'))
      Blank()
    }
    .width('90%')
    .height(44)
    .padding({ left: 16, right: 16 })
    .backgroundColor(Color.White)
    .borderRadius(22)
    .shadow({ radius: 4, color: 'rgba(0,0,0,0.05)', offsetY: 2 })
    .margin({ top: 12, bottom: 8 })
    .alignItems(VerticalAlign.Center)
  }

  @Builder
  SubjectSection() {
    Column() {
      Row() {
        Text($r('app.string.popular_subjects'))
          .fontSize(18)
          .fontWeight(FontWeight.SemiBold)
          .fontColor($r('app.color.text_primary'))
        Blank()
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 12, bottom: 8 })

      SubjectGrid({ subjects: this.subjects })
    }
    .width('100%')
  }

  @Builder
  ContinueSection() {
    if (this.courses[0].progress > 0) {
      Column() {
        Row() {
          Text($r('app.string.continue_learning'))
            .fontSize(18)
            .fontWeight(FontWeight.SemiBold)
            .fontColor($r('app.color.text_primary'))
          Blank()
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 16, bottom: 8 })

        CourseCard({ course: this.courses[0], isContinue: true })
      }
      .width('100%')
    }
  }

  @Builder
  RecommendedSection() {
    Column() {
      Row() {
        Text($r('app.string.recommended_courses'))
          .fontSize(18)
          .fontWeight(FontWeight.SemiBold)
          .fontColor($r('app.color.text_primary'))
        Blank()
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 16, bottom: 8 })

      ForEach(this.courses, (course: Course) => {
        CourseCard({ course: course, isContinue: false })
      }, (course: Course) => course.id.toString())
    }
    .width('100%')
  }

  @Builder
  BottomNav() {
    Row() {
      ForEach(this.tabs, (tab: string, index: number) => {
        Column() {
          Text(this.getTabIcon(index))
            .fontSize(22)
          Text(tab)
            .fontSize(10)
            .fontColor(this.currentIndex === index ? $r('app.color.primary') : $r('app.color.text_light'))
        }
        .layoutWeight(1)
        .padding({ top: 6, bottom: 6 })
        .onClick(() => {
          this.currentIndex = index
        })
      })
    }
    .width('100%')
    .height(60)
    .backgroundColor(Color.White)
    .shadow({ radius: 8, color: 'rgba(0,0,0,0.08)', offsetY: -2 })
  }

  getTabIcon(index: number): string {
    const icons = ['🏠', '📚', '✏️', '👤']
    return icons[index]
  }
}
