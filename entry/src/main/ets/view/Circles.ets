import {GetAll, GetAllData, OperateZan, IsZan} from "ets/viewmodel/PostVM"
import {getAccuracy, getRank, msToSecond, getRankColor} from "ets/viewmodel/CirclesUtil"
@Entry
@ComponentV2
struct Circles {

  @Local All:GetAllData[] = []
  @Local ShowMine:boolean = false
  @Local Refreshing: boolean = false

  async  aboutToAppear(): Promise<void> {
    await this.Refresh()
    console.log(JSON.stringify(this.All))
  }

  private async Refresh(){
    const data = await GetAll()
    this.All = data.data
  }
  @Builder RefreshBuilder(){
    Column({space:12}){
      if (this.Refreshing){
        LoadingProgress().width(30).margin({bottom:20})
      }
    }

  }

  build() {
    Column() {
      Refresh({refreshing:$$this.Refreshing,builder:this.RefreshBuilder}){
      List({ space: 12 }) {
        Repeat<GetAllData>(this.All)
          .each((row: RepeatItem<GetAllData>) => {
            ListItem() {
              Column({ space: 4 }) {
                Row() {
                }.width('100%').justifyContent(FlexAlign.SpaceBetween)


                Row() {
                  Text(`${row.item.post_text}`).fontSize(16)
                }.width('100%').justifyContent(FlexAlign.Start)


                Row({ space: 34 }) {
                  Column({ space: 4 }) {
                    Text('耗时').fontSize(16).opacity(0.4)
                    Text(`${msToSecond(row.item.time_used).toString()}s`)
                      .fontSize(20)
                      .fontColor('#ff89b2ff')
                      .opacity(0.8)
                      .fontWeight(FontWeight.Bold)
                  }.alignItems(HorizontalAlign.Start)

                  Column({ space: 4 }) {
                    Text('题数').fontSize(16).opacity(0.4)
                    Text(row.item.answered_count.toString())
                      .fontSize(20)
                      .fontColor('#ff89b2ff')
                      .opacity(0.8)
                      .fontWeight(FontWeight.Bold)
                  }.alignItems(HorizontalAlign.Start)

                  Column({ space: 4 }) {
                    Text('准确率').fontSize(16).opacity(0.4)
                    Text(`${getAccuracy(row.item.answered_count, row.item.right_count).toString()}%`)
                      .fontSize(20)
                      .fontColor('#ff89b2ff')
                      .opacity(0.8)
                      .fontWeight(FontWeight.Bold)
                  }.alignItems(HorizontalAlign.Start)

                  Column({ space: 4 }) {
                    Text(getRank(row.item.answered_count, row.item.right_count, row.item.time_used))
                      .fontSize(50)
                      .fontWeight(FontWeight.Bold)
                      .offset({ bottom: 5 })
                      .fontColor(getRankColor(getRank(row.item.answered_count, row.item.right_count, row.item.time_used)))
                  }.alignItems(HorizontalAlign.Start).position({ bottom: 0, right: 12 })
                }.width('100%').layoutWeight(1)

                Row() {
                  Row({space:14}){
                    Text(`ID: ${row.item.nickname}`).fontSize(14).opacity(0.4)
                    Text('2026/07/28/15:32').fontSize(14).opacity(0.4)
                  }

                  Row({ space: 5 }) {
                    Image($r('app.media.zan')).width(16)

                    Text(row.item.like_count.toString()).fontSize(16)
                  }.onClick(() => {
                    console.log(JSON.stringify(row.item))
                    const data = OperateZan(row.item.id)
                    this.Refresh()
                  })
                }.width('100%').justifyContent(FlexAlign.SpaceBetween).alignItems(VerticalAlign.Bottom)
              }
              .width('100%')
              .height(140)
              .backgroundColor('#fff')
              .borderRadius(6)
              .padding({
                left: 20,
                right: 20,
                top: 12,
                bottom: 12
              })
            }
          })
          .key((item: GetAllData): string => item.id.toString())
          .virtualScroll()
      }
      }.margin({top:4}).layoutWeight(1).onRefreshing(()=>{
        setTimeout(()=>{
          this.Refresh()
          this.Refreshing = false
        }, 1000)
      })
    }.height('100%').width('100%').padding(20)
  }
}

export {Circles}