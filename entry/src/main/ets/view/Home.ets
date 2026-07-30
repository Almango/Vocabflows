import { WordItem, Result } from "ets/model/Vacab_Interface";
import { LexiconUtil } from "ets/utils/ImportLexicon";
import { FinishAnser } from "ets/commons/FinishAnser";
import { Prompt } from "ets/utils/Base";
import { common } from "@kit.AbilityKit";
import { JSON } from "@kit.ArkTS";



@Entry
@ComponentV2
struct Home {



  private context: common.UIAbilityContext = getContext(this) as common.UIAbilityContext;

  // 计算正确率状态变量：答对数、总答题数
  @Local CorrectCount: number = 0
  @Local TotalCount: number = 0


  @Local SelectCount: string[] = ['10', '15', '20']
  @Local Count:number = 20

  @Local CurrentIndex: number = 0
  @Local Lexicon: WordItem[] = []
  @Local ShowAnser: string = '#FFF'
  @Local LockButtom: boolean = true
  @Local LockSelect: boolean = true
  @Local OptionBg: string[] = ['#fff', '#fff', '#fff', '#fff']
  @Local CurrentOptions: string[] = []
  @Local Start:boolean = false
  @Local SpendTime:number = 0
  @Local Result: Result = { answered_count: this.Count, time_used: this.SpendTime, accuracy: this.getAccuracy(), right_count:this.CorrectCount }


  // 计时器控制器
  Timer: TextTimerController = new TextTimerController()
  // 控制按钮是否可用
  @Local TimerSwitch: boolean = false

  finishAnser_Prompt: CustomDialogController = new CustomDialogController({
    builder: FinishAnser({Result:this.Result, ReStart:()=>{this.LoadLexicon()}}),
    alignment: DialogAlignment.Center,
    autoCancel: true,
    customStyle: true,
  });

  checkAnswer(index: number) {
    const correct = this.Lexicon[this.CurrentIndex].options[0]
    const answer = this.CurrentOptions.findIndex(item => item === correct)
    if (index === answer) {
      this.OptionBg[index] = '#4CAF50'
      this.CorrectCount++
    } else {
      this.OptionBg[index] = '#F44336'
      this.OptionBg[answer] = '#4CAF50'
    }
    this.TotalCount++
  }

  getAccuracy(): number {
    if (this.TotalCount === 0) {
      return 0
    }
    return Number(((this.CorrectCount * 100 / this.TotalCount)).toFixed(1))
  }

  // 重置所有变量
  Reset(){
    this.Start = false
    this.TimerSwitch = false
    this.LockSelect = true
    this.Timer.reset()
    this.SpendTime = 0
    this.CurrentIndex = 0
    this.CorrectCount = 0
    this.TotalCount = 0
    this.OptionBg = ['#FFF','#FFF','#FFF','#FFF']
  }

  // 打乱词库
  ShuffleLexicon(arr: WordItem[]): WordItem[] {
    let result = [...arr]
    for (let i = result.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1))
      const temp = result[i]
      result[i] = result[j]
      result[j] = temp
    }
    return result
  }

  // 打乱选项
  ShuffleOption(arr: string[]): string[] {
    let result = [...arr]

    for (let i = result.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1))
      const temp = result[i]
      result[i] = result[j]
      result[j] = temp
    }
    return result
  }

  // 初始化题库
  async aboutToAppear(): Promise<void> {
    await this.LoadLexicon()
  }

  onPageShow(): void {
    this.LoadLexicon()
  }

  // 加载完整题库，不抽取
  async LoadLexicon(){
    this.Lexicon = await LexiconUtil.loadCityData(this.context)
    this.CurrentIndex = 0
    this.CorrectCount = 0
    this.TotalCount = 0
    this.OptionBg = ['#fff', '#fff', '#fff', '#fff']
    this.CurrentOptions = []
    this.Start = false
    this.Timer.reset()
  }

  // 开始答题：打乱题库并抽取首题
  StartLexicon(){
    this.Lexicon = this.ShuffleLexicon(this.Lexicon)
    this.CurrentOptions = this.ShuffleOption(this.Lexicon[0].options)
  }


  @Styles main_select(){
    .width('48%')
    .height(48)
    .backgroundColor('#ffffff')
    .borderRadius(6)
    .margin({ bottom: 10 })
  }

  @Builder Header() {
    Column({ space: 12 }) {
      Row() {
        Text('准确率').fontSize(15)
        Text(`${this.getAccuracy().toString()}%`).fontSize(15).fontColor('#999')

      }.width('100%').justifyContent(FlexAlign.SpaceBetween)

      Row() {
        Text('进度').fontSize(15)
        Progress({ value: this.TotalCount, total: this.Count}).width(50)

      }.width('100%').justifyContent(FlexAlign.SpaceBetween)

      Row() {
        Text('个数').fontSize(15)
        Select(this.SelectCount.map((item: string): SelectOption => { return { value: item }}))
          .enabled(this.LockSelect)
          .padding(0)
          .fontColor('#999')
          .height('20')
          .constraintSize({ maxWidth: '100%'})
          
          .value(this.Count.toString())
          .onSelect((index: number) => {
            this.Count = parseInt(this.SelectCount[index])
          })
      }.width('100%').justifyContent(FlexAlign.SpaceBetween)

      Row() {
        Text('耗时').fontSize(15)
        TextTimer({ isCountDown: false, controller: this.Timer }).fontSize(15).format("mm.ss.SS").fontColor('#999').onTimer((utc, elapsedTime) => {
          this.SpendTime = elapsedTime
        })
      }.width('100%').justifyContent(FlexAlign.SpaceBetween)

    }
    .width('100%')
    .backgroundColor('#fff')
    .alignItems(HorizontalAlign.Start)
    .padding(16)
    .borderRadius(12)
  }

  @Builder Main() {
    Column({ space: 20 }) {
      if (this.Lexicon.length > 0 && this.CurrentOptions.length > 0) {
        Text(this.Lexicon[this.CurrentIndex].word).fontSize(36).fontColor('#ff4b6481').fontWeight(FontWeight.Medium)
        Text(`/${this.Lexicon[this.CurrentIndex].phonetic}/`).fontSize(16).fontColor('#555').fontWeight(FontWeight.Medium)
        Text(this.Lexicon[this.CurrentIndex].sentence).fontSize(14).fontColor('#999')
        Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween}) {
          ForEach(this.CurrentOptions, (item: string, index: number) => {
            ListItem() {
              Button(item)
                .main_select()
                .enabled(this.LockButtom)
                .stateStyles({
                  disabled: {
                    .opacity(1.0)
                    .backgroundColor('#007AFF')    // 禁用时保持相同背景色
                    .fontColor(Color.White)        // 禁用时保持相同文字颜色
                  }
                })
                .fontColor('#000')
                .backgroundColor(this.OptionBg[index])
                .onClick(() => {
                  if (this.Start) {
                    this.LockButtom = false
                    this.checkAnswer(index)
                    setTimeout(() => {
                      this.LockButtom = true
                      if (this.CurrentIndex < this.Count - 1) {
                        this.CurrentIndex++
                        this.CurrentOptions = this.ShuffleOption(this.Lexicon[this.CurrentIndex].options)
                        this.OptionBg = ['#FFF', '#FFF', '#FFF', '#FFF']
                      } else {
                        this.Start = false
                        this.Timer.pause()
                        Prompt(this.getUIContext(), '答题完成')
                      }
                    }, 1200)
                  }
                  else Prompt(this.getUIContext(), '请点击开始再答题')
                })
            }
          })
        }
      }
      else {
        Text('点击开始后开始作答').padding(12).fontColor('#ff4b6481').fontSize(24)
        Text('取消后则重置题目').fontColor('#ff4b6481').fontSize(20)
      }

    }.width('100%').borderRadius(12).padding(16)
  }

  @Builder Footer() {
    Row() {
      Button('提交作答')
        .width('48%')
        .backgroundColor('#80ffffff')
        .borderRadius(6)
        .backgroundColor('#f67280')
        .onClick(() => {
          if (this.TotalCount >=1 ) {
            this.Result = { answered_count: this.TotalCount, time_used: this.SpendTime, accuracy: this.getAccuracy(), right_count: this.CorrectCount}
            this.Reset()
            this.finishAnser_Prompt.open()
          }
          else {
            Prompt(this.getUIContext(), '您还未答题，无法提交')
          }
        })
      Button(this.Start ? '取消答题':'开始答题')
        .width('48%')
        .backgroundColor('#80ffffff')
        .borderRadius(6)
        .backgroundColor('#61c0bf')
        .onClick(() => {
          if (!this.Start) {
            this.StartLexicon()
            this.Start = true
            this.LockSelect = false
            this.TimerSwitch = true
            this.Timer.start()
          } else {
            this.Start = false
            this.Timer.pause()
            this.Timer.reset()
            this.LoadLexicon()
          }
        })
    }.width('100%').justifyContent(FlexAlign.SpaceBetween).padding(16)
  }

  build() {
    Column() {
      Column({ space: 12 }) {
        this.Header()
        this.Main()
        this.Footer()
      }.width('100%').height('100%').padding(20)
    }.width('100%').height('100%').background('#cadefc')
  }
}


export { Home };
