@Component
struct Launch {
  build() {
    Navigation(){
      Column(){
        Text('欢迎使用单词流')

      }.width('100%').height('100%').justifyContent(FlexAlign.Center)
    }
  }
}