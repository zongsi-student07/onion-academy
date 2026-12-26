import { Subject } from '../model/DataModels';

@Component
export struct SubjectGrid {
  @Prop subjects: Subject[]

  build() {
    Row() {
      ForEach(this.subjects, (subject: Subject) => {
        Column() {
          Text(subject.icon)
            .fontSize(32)
          Text(subject.name)
            .fontSize(12)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.text_primary'))
            .margin({ top: 4 })
        }
        .width(60)
        .alignItems(HorizontalAlign.Center)
        .margin({ top: 8, bottom: 8 })
      }, (subject: Subject) => subject.id.toString())
    }
    .width('100%')
    .padding({ left: 16, right: 16 })
    .justifyContent(FlexAlign.SpaceEvenly)
  }
}
