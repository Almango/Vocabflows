import { Prompt } from "ets/utils/Base";
import { GetVerifyCode, LoginByCode } from "ets/utils/auth";
import { saveToken, checkToken } from "ets/utils/preferences";

@Entry
@ComponentV2
struct Login {
  aboutToAppear(): void {
    if (checkToken()) {
      this.getUIContext().getRouter().replaceUrl({
        url: "pages/Index"
      })
    }
  }

  @Local Account:string = ''
  @Local codeText: string = '获取验证码'
  @Local code:string = '';
  @Local countDown: number = 0

  build() {
    Column({space:12}){
      Column(){
        Text('欢迎登录').fontSize(20).margin({bottom:20})
        Row(){
          Image($r('app.media.phone')).width(20).fillColor('#555').margin({right:12})
          TextInput({placeholder:'请输入手机号'}).fontSize(18).height(50)
            .placeholderFont({size:18}).backgroundColor(Color.Transparent).placeholderColor('#ffbbbbbb').padding(0)
            .onChange((value)=>{
              this.Account = value
            })
        }
        Line().width('100%').height(1).backgroundColor('#ffeeeeee')
        Row({space:12}) {
          Row(){
          Image($r('app.media.code')).width(20).fillColor('#555').margin({right:12})
          TextInput({ placeholder: '请输入验证码' }).fontSize(18).height(50)
            .placeholderFont({size:18}).backgroundColor(Color.Transparent).placeholderColor('#ffbbbbbb').padding(0)
            .onChange((value)=>{
              this.code = value
            })
        }.layoutWeight(1)

          Line().width(1).height(20).backgroundColor('#ffcccccc')
          Text(this.codeText)
            .fontSize(18)
            .fontColor(this.countDown > 0 ? '#ffbbbbbb' : '#ff303030')
            .onClick(async ()=> {
              // 倒计时中直接返回，禁止点击
              if (this.countDown > 0) return

              if (this.Account.length !== 11) {
                Prompt(this.getUIContext(), '请输入有效的手机号')
                return
              }
              // 请求接口获取验证码
              const res = await GetVerifyCode(this.Account)
              if (res.code === 200) {
                // 开始60秒倒计时
                this.countDown = 60
                const timer = setInterval(() => {
                  this.countDown--
                  this.codeText = `${this.countDown}s后重发`
                  if (this.countDown <= 0) {
                    clearInterval(timer)
                    this.codeText = '获取验证码'
                  }
                }, 1000)
              } else {
                Prompt(this.getUIContext(), res.message)
              }
            })

        }
        Line().width('100%').height(1).backgroundColor('#ffeeeeee')
        Button('立即登录').width('100%').height(44).borderRadius(12).backgroundColor('#61c0bf').margin({top:30})
          .enabled(this.Account.length === 11)
          .onClick(async ()=>{
            if (this.code.length === 0){
              Prompt(this.getUIContext(), "验证码不能为空")
            }

            else {
              const message =  await LoginByCode(this.Account, this.code)
              console.log(message.data.refreshToken)
              // ** 保存AccessToken令牌至内存 ** //
              AppStorage.setOrCreate('accessToken', message.data.accessToken)
              console.log('短期Key：',AppStorage.get('accessToken'))

              // ** 保存RefreshTkone令牌至本地持久化 ** //
              saveToken(this.Account, message.data.refreshToken)
              Prompt(this.getUIContext(), message.message)
              this.getUIContext().getRouter().replaceUrl({
                url: "pages/Index"
              })
            }
          })
        Text(){
          Span('登录即表示已同意').fontColor('#999')
          Span('《用户使用协议》').fontColor('#ff086ed9')
        }.fontSize(12).margin({top:20})

      }.width('100%').backgroundColor('#fff').borderRadius(12).padding(24)
    }.width('100%').height('100%').backgroundImage($r('app.media.bg')).padding(14).justifyContent(FlexAlign.Center)
    .backgroundImageSize(ImageSize.Cover)
  }
}