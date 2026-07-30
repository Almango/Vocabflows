import { Result } from "ets/model/Vacab_Interface";
import {checkToken} from "ets/utils/preferences";
import {formatMsToStr} from "ets/utils/HeaderFunction";
import {SubmitAnswer} from "ets/viewmodel/PostVM"
import {Prompt} from "ets/utils/Base";




@CustomDialog
export struct FinishAnser {
  controller?: CustomDialogController;
  @State Text: string = ''
  @Prop Result: Result
  @Require ReStart:()=> void
  @Styles RowFormat(){
    .width('100%')
  }

  build() {
    Column({ space: 16 }) {
      // Image($r('app.media.finish_1')).width('100%').borderRadius(12)
      Text('答题结果').fontSize(20).fontWeight(FontWeight.Medium).margin({bottom:10})
      Column({space:10}) {
        Row() {
          Text('个数').fontSize(16)
          Text(this.Result.answered_count.toLocaleString()).fontSize(16).fontColor('#999')
        }.RowFormat().justifyContent(FlexAlign.SpaceBetween)

        Row() {
          Text('耗时').fontSize(16)
          Text(formatMsToStr(this.Result.time_used)).fontSize(16).fontColor('#999')
        }.RowFormat().justifyContent(FlexAlign.SpaceBetween)

        Row() {
          Text('准确率').fontSize(16)
          Text(`${this.Result.accuracy.toString()}%`).fontSize(16).fontColor('#999')
        }.RowFormat().justifyContent(FlexAlign.SpaceBetween)

        TextInput({ placeholder: '要不要说点什么？' })
          .margin({top:12})
          .fontSize(16)
          .placeholderFont({ size: 16 })
          .padding(0)
          .placeholderColor('#999')
          .height(18)
          .borderRadius(0)
          .backgroundColor(Color.Transparent)
          .onChange((value)=>{
            this.Result.post_text = value
          })
        Line().width('100%').height(1).backgroundColor('#ffeeeeee')
      }
      Row(){
        Button('再来一次').backgroundColor('#c3bef0').borderRadius(6)
          .onClick(()=>{
            this.ReStart()
            this.controller?.close()
          })
        Button(checkToken() ? '立即打卡' : '登录打卡').backgroundColor('#61c0bf').borderRadius(6)
          .onClick(async ()=>{
            if (checkToken()) {
              const data = await SubmitAnswer(this.Result)
              Prompt(this.getUIContext(), data.message)
              this.controller?.close()
            }
            else {
              this.controller?.close()
              this.getUIContext().getRouter().replaceUrl({url:'view/Login'})
            }
          })
      }.width('100%').justifyContent(FlexAlign.SpaceBetween)
    }

    .borderRadius(12)
    .width('90%')
    .backgroundColor('#fff')
    .padding(24)
  }
}