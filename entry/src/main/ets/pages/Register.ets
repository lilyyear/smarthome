import {http} from '@kit.NetworkKit'
import { AppStorageV2, prompt } from '@kit.ArkUI';
import { UIContext } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';
import { jsonType } from '../modules/UserInfo';
import { BASE_URL } from '../modules/config';

@Builder
export function RegisterPageBuilder(){
  RegisterPage()
}

@Component
struct RegisterPage {
  pathStack: NavPathStack = new NavPathStack();
  // @State username:string='xlj09666'
  @State emailname:string='3586576469@qq.com'
  // @State password:string='123456'
  @State codeEmail:string=''
  @State confirmPassword:string='123456'
  @State email:string = '123456789'
  @State phoneNumber:string='66666666'
  @State countDatastring:string = ''
  @State countData:number = 60
  private interID: number = -1
  @State isButtonClicked: boolean = false; // 初始为未点击状态
  countSub(){
    this.interID = setInterval(()=>{
      if (this.countData>1) {
        this.countDatastring = this.countData.toString()
        this.countData--
      }else {
        clearInterval(this.interID)
        this.countDatastring = ''
      }
    },1000)
    setTimeout(() => {
      this.isButtonClicked = false;
    }, 60000); // 假设倒计时60秒，结束后恢复样式
  }

  build() {
    NavDestination() {
      Column({ space: 20 }) {
        Text("Hello~")
          .fontSize(30)
          .margin({ bottom:10,top:10})
        Text('欢迎您使用')
          .fontSize(30)
          .margin({bottom:30})
        Text('用户注册')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 20 });

        // TextInput({ placeholder: '用户名', text: this.username })
        //   .width('80%')
        //   .onChange((v) => this.username = v)
        //   .onBlur(()=>{
        //     prompt.showToast({
        //       message:'用户名长度不够6位！',
        //       duration: 3000
        //     })
        //   })
        //
        // TextInput({ placeholder: '密码', text: this.password })
        //   .type(InputType.Password)
        //   .width('80%')
        //   .onChange((v) => this.password = v)

        TextInput({ placeholder: '请注册邮箱', text: this.codeEmail })
          .width('80%')
          .onChange((v) => this.email = v)
          .onBlur(() => {
            if (this.emailname.length<6) {
              prompt.showToast({
                message: '邮箱格式不正确！',
                duration: 3000
              })
            }
          })


        Row(){
          TextInput({ placeholder: '验证码', text: this.codeEmail })
            .type(InputType.Password)
            .width('50%')
            .onChange((v) => this.codeEmail = v)

          Text('获取验证码' + this.countDatastring)
            .fontColor(this.isButtonClicked ? '#AAAAAA' : '#fff') // 点击后字体变灰
            .border({ width: 1, radius: 10 })
            .backgroundColor(this.isButtonClicked ? '#DBDBDB' : '#B2A496')
            .padding(5)
            .margin(10)
            .onClick(()=>{
              this.isButtonClicked = true;
              //clearInterval(this.interID)
              this.countSub()
              this.sendToEmail()
            })
        }


        // TextInput({ placeholder: '确认密码', text: this.confirmPassword })
        //   .type(InputType.Password)
        //   .width('80%')
        //   .onChange((v) => this.confirmPassword = v);

        Button('注册')
          .width('70%')
          .height(50)
          .fontColor('#FFF')
          .backgroundColor('#00B26A')
          .borderRadius(8)
          .onClick(() => this.registerToServer());

        Row() {
          Radio({value:'agree',group:'agreement'})
          Text('已阅读并同意')
          Text('用户协议')
            .fontColor('#007DFF')
            .onClick(() => {
              console.info('打开用户协议')
            })
          Text('和')
          Text('隐私声明')
            .fontColor('#007DFF')
            .onClick(() => {
              console.info('打开隐私声明')
            })
        }

        Text(){
          Span('已有账号?')
          Span('立即登录')
            .decoration({ type: TextDecorationType.Underline })
            .fontColor(Color.Blue)

        }



        Text('其他登录方式')
          .fontSize(10)
          .margin({bottom:10})
        Divider().strokeWidth(1).color(Color.Grey).margin({bottom:10})
        Row() {
          Image($r('app.media.weixin1'))
            .width(40)
            .margin({right:25})
          Image($r('app.media.weibo'))
            .width(30)
          Image($r('app.media.QQ'))
            .width(36)
            .margin({left:25})
        }
        Row(){
          Text('微信登录')
            .fontSize(10)
            .margin({right:25})
          Text('微博登录')
            .fontSize(10)
          Text('QQ登录')
            .fontSize(10)
            .margin({left:25})
        }

      }
      .width('100%')
      .height('100%')
      .backgroundImage($r('app.media.2'))
      .backgroundImageSize(ImageSize.Cover)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)

    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }

  // 把用户注册的信息拿到， 并把这些信息发送到后台
  async registerToServer() {
    if (this.emailname.length<6&&this.codeEmail.length<6){
      prompt.showToast({
        message:'用户名或者密码不符合要求！',
        duration: 3000
      })
      return
    }

    // if (this.username.length<6&&this.password.length<6){
    //   prompt.showToast({
    //     message:'用户名或者密码不符合要求！',
    //     duration: 3000
    //   })
    //   return
    // }
    // if (this.password!=this.confirmPassword){
    //   prompt.showToast({
    //     message:'您输入的两次密码不一致！',
    //     duration: 3000
    //   })
    //   return
    // }
    // http 请求的对象  请求外部路由的
    let httpRequest = http.createHttp()
    // 发送请求
    const responseData =await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/register`,
      {
        method: http.RequestMethod.POST, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
        // 开发者根据自身业务需要添加header字段。
        header: {
          'Content-Type': 'application/json'
        },
        // 当使用POST请求时此字段用于传递请求体内容，具体格式与服务端协商确定。
        extraData: {
          emailname: this.emailname,
          codeEmail: this.codeEmail,
          confirmPassword: this.confirmPassword,
          email: this.email,
        },
        expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
      }
    )
    // 解析传过来的json数据
    const jsonData:jsonType = JSON.parse(responseData.result.toString())

    console.log(jsonData.data.username)
    if (jsonData.code === 200) {
      prompt.showToast({
        message:'注册成功！',
        duration: 3000
      })
      this.pathStack.pushPathByName("LoginPage",null,false)


    } else {
      prompt.showToast({
        message:'注册失败！',
        duration: 3000
      })
    }
  }

  async sendToEmail() {
    if (this.emailname.length<6&&this.codeEmail.length<6){
      prompt.showToast({
        message:'用户名或者密码不符合要求！',
        duration: 3000
      })
      return
    }

    // http 请求的对象  请求外部路由的
    let httpRequest = http.createHttp()
    // 发送请求
    const responseData =await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/email?email=`+this.emailname,
      {
        method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
        // 开发者根据自身业务需要添加header字段。
        header: {
          'Content-Type': 'application/json'
        },
        expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
      }
    )


  }
}

//
//
//
//
//
//
//
//
//
//
//
//
//http://192.168.1.103:8000/api/login?username=hahaha&password=999999
//
//
//
//
//
//
//
//
//
//
//
//
// import { AppStorageV2 } from '@kit.ArkUI';
// //注册页
// @Builder
// export function RegisterPageBuilder(){
//   RegisterPage()
// }
//
// @Component
// struct RegisterPage {
//   pathStack: NavPathStack = new NavPathStack();
//   @State code:string = ''
//
//   build() {
//     NavDestination(){
//       Column() {
//         Text("Hello~")
//           .fontSize(30)
//           .margin({ bottom:10,top:80})
//         Text('欢迎您使用')
//           .fontSize(30)
//           .margin({bottom:60})
//         Text('登录/注册')
//           .fontSize(15)
//           .margin({right:250,bottom:10})
//         TextInput({placeholder:('+86 | 请输入电话号码')})
//           .margin({ bottom:15 })
//           .height(40)
//           .width(300)
//
//         Toggle({type:ToggleType.Button,isOn:true}) {
//           Text('获取验证码')
//             .fontSize(20)
//             .fontColor('#182431')
//         }.width(300).height(40).margin({bottom:30})
//
//         Row() {
//           Radio({value:'agree',group:'agreement'})
//           Text('已阅读并同意')
//           Text('用户协议')
//             .fontColor('#007DFF')
//             .onClick(() => {
//               console.info('打开用户协议')
//             })
//           Text('和')
//           Text('隐私声明')
//             .fontColor('#007DFF')
//             .onClick(() => {
//               console.info('打开隐私声明')
//             })
//         }.margin({bottom:50})
//
//
//         Button() {
//           Text('登录')
//             .fontColor(Color.White)
//             .fontWeight(FontWeight.Bolder)
//             .fontSize(30)
//
//         }
//         .type(ButtonType.Capsule)
//         .margin({bottom:10})
//         .backgroundColor('#99D6FF')
//         .width("35%")
//         .height('6%')
//         .onClick(() => {
//           this.pathStack.replacePathByName('LayoutPage',null,false)
//         })
//
//
//         Text(){
//           Span('已有账号?')
//           Span('立即登录')
//             .decoration({ type: TextDecorationType.Underline })
//             .fontColor(Color.Blue)
//
//         }.margin({bottom:50})
//
//
//
//         Text('其他登录方式')
//           .fontSize(10)
//           .margin({bottom:30})
//         Divider().strokeWidth(1).color(Color.Grey).margin({bottom:10})
//         Row() {
//           Image($r('app.media.weixin1'))
//             .width(40)
//             .margin({right:25})
//           Image($r('app.media.weibo'))
//             .width(30)
//           Image($r('app.media.QQ'))
//             .width(36)
//             .margin({left:25})
//         }
//         Row(){
//           Text('微信登录')
//             .fontSize(10)
//             .margin({right:25})
//           Text('微博登录')
//             .fontSize(10)
//           Text('QQ登录')
//             .fontSize(10)
//             .margin({left:25})
//         }
//
//
//
//
//       }
//       .backgroundImage($r('app.media.2'))
//       .backgroundImageSize(ImageSize.Cover)
//       .height('100%')
//       .width('100%')
//       .alignItems(HorizontalAlign.Center)
//     }
//     .onReady((context: NavDestinationContext) => {
//       this.pathStack = context.pathStack;
//     })
//
//
//   }
//
// }