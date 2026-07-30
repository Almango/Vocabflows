@Entry
@ComponentV2
struct Launch {
  @Local isAnimated:boolean = false
  onPageShow(): void {
    this.getUIContext().animateTo({duration:2000,onFinish:()=>{  //onFinish: 动画完成后的回调
      setTimeout(()=>{
        this.getUIContext().getRouter().replaceUrl({
          url: 'pages/Index' // 不需要加 .ets 后缀，也不需要前面的斜杠（视版本而定，建议不加）
        })
      },1000)
    }},()=>{
      this.isAnimated = true
    })
  }
  build() {
      Column({space:20}){
      Image($r('app.media.icon')).width(100).borderRadius(24)
        .translate({x:this.isAnimated?0:-400,y:0})
        .animation({
          duration:800, // 动画时长 800ms
          curve:Curve.EaseOut, // 动画曲线，先快后慢
          delay:200  // 延迟 200ms 开始
        })
      Text('词汇流').fontSize(22).fontWeight(FontWeight.Bolder).fontColor('#595959')
      // 初始位置在右侧 (200)，当 isAnimated 变为 true 时，translate 变为 0，文字移回原位
        .translate({x:this.isAnimated?0:400,y:0})
        .animation({
          duration:800,
          curve:Curve.EaseOut,
          delay:200
        })
      Text('Vocabflows Word').fontColor('#ffd7d7d7').position({bottom:10, right: '33%'})
    }
      .height('100%')
      .width('100%')
      .padding({top:150})
    }
}