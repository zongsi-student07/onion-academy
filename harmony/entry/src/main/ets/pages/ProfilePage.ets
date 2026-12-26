import { UserStats, Course } from '../model/DataModels';
import { MockData } from '../utils/Constants';

@Component
struct ProfilePage {
  @State userStats: UserStats = MockData.userStats;
  @State courses: Course[] = MockData.courses;

  build() {
    Column() {
      this.UserHeader()

      Scroll() {
        Column() {
          this.StatsSection()
          this.CourseProgressSection()
          this.SettingsSection()
        }
        .width('100%')
        .padding({ bottom: 20 })
      }
      .scrollable(ScrollDirection.Vertical)
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
  }

  @Builder
  UserHeader() {
    Column() {
      Column() {
        Image($r('app.media.icon'))
          .width(72)
          .height(72)
          .borderRadius(36)
          .margin({ top: 20 })

        Text('努力学习的小明')
          .fontSize(20)
          .fontWeight(FontWeight.SemiBold)
          .fontColor(Color.White)
          .margin({ top: 12 })

        Row() {
          Text('🏆')
            .fontSize(16)
          Text(`已连续学习 ${this.userStats.streakDays} 天`)
            .fontSize(14)
            .fontColor('rgba(255,255,255,0.8)')
            .margin({ left: 4 })
        }
        .margin({ top: 4 })
      }
      .width('100%')
      .padding({ bottom: 28 })
    }
    .width('100%')
    .backgroundColor($r('app.color.secondary'))
    .borderRadius({ bottomLeft: 32, bottomRight: 32 })
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  StatsSection() {
    Row() {
      this.StatItem('📚', this.userStats.completedCourses.toString(), $r('app.string.courses_completed'))
      this.StatItem('✏️', this.userStats.completedLessons.toString(), '完成课时')
      this.StatItem('⏱️', this.userStats.totalStudyTime, $r('app.string.study_time'))
    }
    .width('94%')
    .padding(20)
    .backgroundColor(Color.White)
    .borderRadius(16)
    .margin({ top: -20 })
    .shadow({ radius: 8, color: 'rgba(0,0,0,0.05)', offsetY: 4 })
  }

  @Builder
  StatItem(icon: string, value: string, label: ResourceStr) {
    Column() {
      Text(icon)
        .fontSize(24)
      Text(value)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.text_primary'))
        .margin({ top: 4 })
      Text(label)
        .fontSize(12)
        .fontColor($r('app.color.text_light'))
        .margin({ top: 2 })
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  CourseProgressSection() {
    Column() {
      Row() {
        Text($r('app.string.learning_progress'))
          .fontSize(18)
          .fontWeight(FontWeight.SemiBold)
          .fontColor($r('app.color.text_primary'))
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 24, bottom: 8 })

      ForEach(this.courses.filter(c => c.progress > 0), (course: Course) => {
        Column() {
          Row() {
            Text(course.title)
              .fontSize(14)
              .fontColor($r('app.color.text_primary'))
            Blank()
            Text(`${course.progress}%`)
              .fontSize(13)
              .fontColor($r('app.color.primary'))
          }
          .width('100%')

          Progress({ value: course.progress, total: 100, type: ProgressType.Linear })
            .width('100%')
            .height(8)
            .color($r('app.color.primary'))
            .backgroundColor($r('app.color.divider'))
            .borderRadius(4)
            .margin({ top: 6 })
        }
        .width('100%')
        .padding(16)
        .backgroundColor(Color.White)
        .borderRadius(12)
        .margin({ top: 8 })
      })
    }
    .width('94%')
  }

  @Builder
  SettingsSection() {
    Column() {
      this.SettingItem('📖', '我的收藏')
      this.SettingItem('📊', '学习报告')
      this.SettingItem('🔔', '消息通知')
      this.SettingItem('⚙️', '设置')
      this.SettingItem('❓', '帮助与反馈')
    }
    .width('94%')
    .backgroundColor(Color.White)
    .borderRadius(16)
    .margin({ top: 16 })
    .padding({ left: 4, right: 4 })
  }

  @Builder
  SettingItem(icon: string, label: string) {
    Row() {
      Text(icon)
        .fontSize(20)
      Text(label)
        .fontSize(15)
        .fontColor($r('app.color.text_primary'))
        .margin({ left: 12 })
      Blank()
      Text('›')
        .fontSize(20)
        .fontColor($r('app.color.text_light'))
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 14, bottom: 14 })
    .borderRadius(12)
    .onClick(() => {})
  }
}
