import { Question } from '../model/DataModels';
import { MockData } from '../utils/Constants';

@Component
struct ExercisePage {
  @State questions: Question[] = MockData.questions;
  @State currentIndex: number = 0;
  @State selectedIndex: number = -1;
  @State showResult: boolean = false;
  @State score: number = 0;
  @State isFinished: boolean = false;

  get currentQuestion(): Question {
    return this.questions[this.currentIndex]
  }

  build() {
    Column() {
      if (!this.isFinished) {
        this.QuizHeader()
        this.QuestionCard()
      } else {
        this.ResultCard()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.background'))
  }

  @Builder
  QuizHeader() {
    Column() {
      Row() {
        Text($r('app.string.quiz_title'))
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.text_primary'))
        Blank()
        Text(`第 ${this.currentIndex + 1}/${this.questions.length} 题`)
          .fontSize(14)
          .fontColor($r('app.color.text_light'))
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 16, bottom: 8 })

      Row() {
        ForEach(this.questions, (q: Question, index: number) => {
          Column() {
            Text((index + 1).toString())
              .fontSize(12)
              .fontColor(index <= this.currentIndex ? Color.White : $r('app.color.text_light'))
          }
          .width(28)
          .height(28)
          .borderRadius(14)
          .backgroundColor(index <= this.currentIndex ? $r('app.color.primary') : $r('app.color.divider'))
          .alignItems(HorizontalAlign.Center)
          .justifyContent(FlexAlign.Center)
          .margin({ right: 6 })
        })
      }
      .width('100%')
      .padding({ left: 20, right: 20 })
    }
    .width('100%')
    .backgroundColor(Color.White)
    .padding({ bottom: 12 })
  }

  @Builder
  QuestionCard() {
    Column() {
      Scroll() {
        Column() {
          Text(this.currentQuestion.content)
            .fontSize(17)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.text_primary'))
            .lineHeight(26)
            .width('100%')
            .margin({ top: 20, bottom: 24 })

          ForEach(this.currentQuestion.options, (option: string, index: number) => {
            this.OptionItem(option, index)
          })

          if (this.showResult) {
            Column() {
              Text(this.selectedIndex === this.currentQuestion.correctIndex ?
                $r('app.string.correct_answer') : $r('app.string.wrong_answer'))
                .fontSize(16)
                .fontWeight(FontWeight.SemiBold)
                .fontColor(this.selectedIndex === this.currentQuestion.correctIndex ?
                  $r('app.color.success') : $r('app.color.error'))
                .margin({ top: 16 })

              Text(this.currentQuestion.explanation)
                .fontSize(14)
                .fontColor($r('app.color.text_secondary'))
                .lineHeight(22)
                .width('100%')
                .margin({ top: 8 })
                .backgroundColor('#F8FAFC')
                .padding(12)
                .borderRadius(8)

              Button(this.currentIndex < this.questions.length - 1 ?
                $r('app.string.next_question') : '查看结果')
                .width('100%')
                .height(48)
                .backgroundColor($r('app.color.primary'))
                .borderRadius(24)
                .fontColor(Color.White)
                .fontSize(16)
                .margin({ top: 20 })
                .onClick(() => {
                  if (this.currentIndex < this.questions.length - 1) {
                    this.currentIndex++
                    this.selectedIndex = -1
                    this.showResult = false
                  } else {
                    this.isFinished = true
                  }
                })
            }
            .width('100%')
          } else {
            Button($r('app.string.submit_answer'))
              .width('100%')
              .height(48)
              .backgroundColor(this.selectedIndex >= 0 ? $r('app.color.primary') : $r('app.color.divider'))
              .borderRadius(24)
              .fontColor(this.selectedIndex >= 0 ? Color.White : $r('app.color.text_light'))
              .fontSize(16)
              .margin({ top: 20 })
              .enabled(this.selectedIndex >= 0)
              .onClick(() => {
                if (this.selectedIndex === this.currentQuestion.correctIndex) {
                  this.score++
                }
                this.showResult = true
              })
          }
        }
        .width('100%')
        .padding(20)
      }
      .scrollable(ScrollDirection.Vertical)
      .width('100%')
    }
    .width('94%')
    .backgroundColor(Color.White)
    .borderRadius(16)
    .margin({ top: 16 })
    .shadow({ radius: 8, color: 'rgba(0,0,0,0.05)', offsetY: 2 })
  }

  @Builder
  OptionItem(option: string, index: number) {
    Row() {
      Column() {
        Text(String.fromCharCode(65 + index))
          .fontSize(14)
          .fontWeight(FontWeight.SemiBold)
          .fontColor(this.getOptionColor(index))
      }
      .width(32)
      .height(32)
      .borderRadius(16)
      .backgroundColor(this.getOptionBg(index))
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)

      Text(option)
        .fontSize(15)
        .fontColor(this.selectedIndex === index ? $r('app.color.text_primary') : $r('app.color.text_secondary'))
        .margin({ left: 12 })
      Blank()
    }
    .width('100%')
    .padding(14)
    .backgroundColor(this.getOptionBg(index))
    .borderRadius(12)
    .border({
      width: 1,
      color: this.selectedIndex === index ? $r('app.color.primary') : $r('app.color.divider')
    })
    .margin({ bottom: 10 })
    .onClick(() => {
      if (!this.showResult) {
        this.selectedIndex = index
      }
    })
  }

  getOptionColor(index: number): ResourceColor {
    if (!this.showResult) {
      return this.selectedIndex === index ? Color.White : $r('app.color.text_secondary')
    }
    if (index === this.currentQuestion.correctIndex) {
      return Color.White
    }
    if (index === this.selectedIndex) {
      return Color.White
    }
    return $r('app.color.text_secondary')
  }

  getOptionBg(index: number): ResourceColor {
    if (!this.showResult) {
      return this.selectedIndex === index ? $r('app.color.primary') : '#F8FAFC'
    }
    if (index === this.currentQuestion.correctIndex) {
      return $r('app.color.success')
    }
    if (index === this.selectedIndex) {
      return $r('app.color.error')
    }
    return '#F8FAFC'
  }

  @Builder
  ResultCard() {
    Column() {
      Column() {
        Text('🎉')
          .fontSize(64)

        Text(`${this.score} / ${this.questions.length}`)
          .fontSize(48)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.primary'))
          .margin({ top: 16 })

        Text(`${this.score >= this.questions.length * 0.8 ? '太棒了！' : '继续加油！'}`)
          .fontSize(18)
          .fontColor($r('app.color.text_primary'))
          .margin({ top: 8 })

        Text(`正确率 ${Math.round(this.score / this.questions.length * 100)}%`)
          .fontSize(14)
          .fontColor($r('app.color.text_light'))
          .margin({ top: 4 })
      }
      .width('100%')
      .padding(40)
      .backgroundColor(Color.White)
      .borderRadius(16)
      .alignItems(HorizontalAlign.Center)

      Button('重新练习')
        .width('90%')
        .height(48)
        .backgroundColor($r('app.color.primary'))
        .borderRadius(24)
        .fontColor(Color.White)
        .fontSize(16)
        .margin({ top: 24 })
        .onClick(() => {
          this.currentIndex = 0
          this.selectedIndex = -1
          this.showResult = false
          this.score = 0
          this.isFinished = false
        })
    }
    .width('90%')
    .justifyContent(FlexAlign.Center)
    .margin({ top: 60 })
  }
}
