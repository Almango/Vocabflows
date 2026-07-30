import { Functions } from "ets/model/Mine_interface";
import { hideAccount } from "ets/viewmodel/MineUtil";
import {checkToken, clearToken, showToken} from "ets/utils/preferences"
import {Prompt} from "ets/utils/Base"


@Entry
@ComponentV2
struct Mine {
  @Local Functions: Functions[] = [
    { icon: $r('app.media.record'), title: '我的打卡', onclick: () => {
      this.getUIContext().getRouter().pushUrl({ url: 'view/MyRecord' })
    }},
    { icon: $r('app.media.update'), title: '检查更新', onclick: () => {Prompt(this.getUIContext(),'当前已是最新版本')} },
    { icon: $r('app.media.about'), title: '关于', onclick: () => {Prompt(this.getUIContext(),'功能待开发')} }
  ]

  build() {
    Column({ space: 24 }) {
        Column({ space: 18 }) {
          if (checkToken()){
            Image($r('app.media.avator')).width('100').borderRadius(50)
            Text(hideAccount(showToken()[0])).fontSize(18)
          }
          else {
            Text('暂未登录').fontSize(18).fontWeight(FontWeight.Medium)
          }

          Column() {
            List() {
              ListItemGroup({ space: 12 }) {
                ForEach(this.Functions, (item: Functions, index) => {
                  ListItem() {
                    Row() {
                      Row({ space: 12 }) {
                        Image(item.icon).width(18).fillColor('#ff0b151d')
                        Text(item.title).fontSize(16).fontColor('#ff0a0f15')
                      }.layoutWeight(1)
                      Image($r('app.media.right')).width(16).fillColor('#ffc8c8c8')
                    }.margin({ top: 10, bottom: 10 }).width('100%').onClick(item.onclick)
                  }
                })
              }
              .width('100%')
              .borderRadius(6)
              .backgroundColor('#ffffff')
              .padding({
                left: 16,
                right: 16,
                top: 8,
                bottom: 8
              })
              .divider({ strokeWidth: 1, color: '#fff3f3f3' })
            }
          }.margin({top:20})
        }.height('100%').justifyContent(FlexAlign.Center).layoutWeight(1)

        Button(checkToken() ? '退出登录' : '立即登录').width('100%')
          .backgroundColor(checkToken() ? '#f67280' : '#61c0bf').borderRadius(6)
          .onClick(()=>{
            if(checkToken()){
              clearToken()
              this.getUIContext().getRouter().pushUrl({
                url:'view/Login'
              })
            }
            else {
              this.getUIContext().getRouter().pushUrl({
                url:'view/Login'
              })
            }
          })



      }.height('100%').width('100%').padding(24)
  }


}

export { Mine }