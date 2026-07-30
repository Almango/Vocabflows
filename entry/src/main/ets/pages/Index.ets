import {Home} from "ets/view/Home";
import {Mine} from "ets/view/Mine";
import {Lexicon} from "ets/view/Lexicon";
import {Circles} from "ets/view/Circles";
import { AppStorageV2 } from "@kit.ArkUI";


@Entry()
@ComponentV2
struct Index {
  pageStack: NavPathStack = new NavPathStack();
  @Local CurrentTabIndex:number = 0;
  @Local nvaPathStack:NavPathStack=AppStorageV2.connect(NavPathStack,'navPathStack',()=>new NavPathStack())!;
  @Builder CustomTabBars(index: number, title: string, icon: Resource) {
    Column({space:5}) {
      Image(icon)
        .width(30)
        .height(30)
        .fillColor(this.CurrentTabIndex === index ? '#ff474747' : '#ffb1b1b1'  )
    }
  }
  build() {
      Column({space:20}){
        Tabs({barPosition: BarPosition.End}){
          TabContent(){
            Home()
          }.tabBar(this.CustomTabBars(0, '答题', $r('app.media.edit')))
          TabContent(){
            Lexicon()
          }.tabBar(this.CustomTabBars(1, '词库', $r('app.media.lexicon')))
          TabContent(){
            Circles()
          }.tabBar(this.CustomTabBars(2, '圈子', $r('app.media.browse')))
          TabContent(){
            Mine()
          }.tabBar(this.CustomTabBars(3, '我的', $r('app.media.user')))
        }
        // .animationDuration(0)
        .scrollable(false)
        .onChange((index: number) => {
          this.CurrentTabIndex = index;
          console.log(this.CurrentTabIndex.toString())
        })
      }.width('100%').height('100%').background('#cadefc')
  }
}