// import {http} from '@kit.NetworkKit'
// import { AppStorageV2, prompt } from '@kit.ArkUI';
// import { UIContext } from '@kit.ArkUI';
// import { BusinessError } from '@kit.BasicServicesKit';
// import { jsonType, userType } from '../modules/UserInfo';
//
// @Builder
// export function LoginPageBuilder(){
//   LoginPage()
// }
//
// @Component
// struct LoginPage {
//   pathStack: NavPathStack = new NavPathStack();
//   @State username:string='xlj09666'
//   @State password:string='123456'
//
//   build() {
//     NavDestination() {
//       Column({ space: 20 }) {
//         Text('用户登录')
//           .fontSize(26)
//           .fontWeight(FontWeight.Bold)
//           .margin({ top: 60 })
//
//         TextInput({ placeholder: '请输入用户名', text: this.username })
//           .width('80%')
//           .onChange((v) => this.username = v)
//
//         TextInput({ placeholder: '请输入密码', text: this.password })
//           .type(InputType.Password)
//           .width('80%')
//           .onChange((v) => this.password = v)
//
//         Button('登录')
//           .width('70%')
//           .height(50)
//           .fontColor('#FFF')
//           .backgroundColor('#007DFF')
//           .borderRadius(8)
//           .onClick(() => {
//             //调用后台 API
//             this.loginToServer()
//           })
//       }
//       .width('100%')
//       .height('100%')
//       .justifyContent(FlexAlign.Center)
//       .alignItems(HorizontalAlign.Center)
//
//     }
//     .onReady((context: NavDestinationContext) => {
//           this.pathStack = context.pathStack;
//         })
//   }
//
//   async loginToServer() {
//     if (this.username.length<6){
//       prompt.showToast({
//         message:'用户名不符合要求！',
//         duration: 3000
//       })
//       return
//     }
//     if (this.password.length<6) {
//       prompt.showToast({
//         message: '密码不符合要求！',
//         duration: 3000
//       })
//       return
//
//     }
//     //http请求对象 请求外部路由
//     let httpRequest = http.createHttp();
//     //发送请求
//     const responseData = await httpRequest.request(
//       // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
//       "http://192.168.24.131:8000/api/login?username=" + this.username + "&password=" + this.password,
//       {
//         method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
//         // 开发者根据自身业务需要添加header字段。
//         header: {
//           'Content-Type': 'application/json'
//         },
//
//         expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
//       }
//     );
//     //获取代码
//     console.log(responseData.result.toString())
//
//     //json解析数据
//     const jsonData: jsonType = JSON.parse(responseData.result.toString())
//     //获取判断
//     if (jsonData.code === 200) {
//       prompt.showToast({
//         message:jsonData.message,
//         duration: 2000
//       })
//       AppStorage.SetOrCreate<userType>("userInfo",jsonData.data)
//       this.pathStack.pushPathByName("LayoutPage",null,false)
//
//
//     } else {
//       prompt.showToast({
//         message:jsonData.message,
//         duration: 2000
//       })
//     }
//
//
//
//
//
//   }
// }






import {http} from '@kit.NetworkKit'
import { AppStorageV2, prompt } from '@kit.ArkUI';
import { UIContext } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';
import { jsonType, userType } from '../modules/UserInfo';
import { BASE_URL } from '../modules/config';
import data_Preferences from '@ohos.data.preferences';
@Builder
export function LoginPageBuilder(){
  LoginPage()
}

@Component
struct LoginPage {
  pathStack: NavPathStack = new NavPathStack();
  @State username:string='xlj09666'
  @State password:string='123456'

  build() {
    NavDestination() {
      Column({ space: 20 }) {
        Image($r('app.media.logo1'))
          .width(100)
          .margin({bottom:10,top:40})
        Text('用户登录')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 60 })

        TextInput({ placeholder: '请输入用户名', text: this.username })
          .width('80%')
          .onChange((v) => this.username = v)

        TextInput({ placeholder: '请输入密码', text: this.password })
          .type(InputType.Password)
          .width('80%')
          .onChange((v) => this.password = v)

        Button('登录')
          .width('70%')
          .height(50)
          .fontColor('#FFF')
          .backgroundColor('#007DFF')
          .borderRadius(8)
          .onClick(() => {
            //调用后台 API
            this.loginToServer()
          })


        Text('其他登录方式')
          .fontSize(10)
          .margin({bottom:8})
        Divider().strokeWidth(1).color(Color.Grey).margin({bottom:10})
        Row() {
          Image($r('app.media.weixin1'))
            .width(40)
            .margin({right:35})
          Image($r('app.media.weibo'))
            .width(30)
          Image($r('app.media.QQ'))
            .width(36)
            .margin({left:35})
        }
        Row(){
          Text('微信登录')
            .fontSize(10)
            .margin({right:35})
          Text('微博登录')
            .fontSize(10)
          Text('QQ登录')
            .fontSize(10)
            .margin({left:35})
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

  async loginToServer() {
    if (this.username.length<6){
      prompt.showToast({
        message:'用户名不符合要求！',
        duration: 3000
      })
      return
    }
    if (this.password.length<6) {
      prompt.showToast({
        message: '密码不符合要求！',
        duration: 3000
      })
      return

    }
    //http请求对象 请求外部路由
    let httpRequest = http.createHttp();
    //发送请求
    const responseData = await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/login?username=` + this.username + "&password=" + this.password,
      {
        method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
        // 开发者根据自身业务需要添加header字段。
        header: {
          'Content-Type': 'application/json'
        },

        expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
      }
    );
    //获取代码
    console.log(responseData.result.toString())

    //json解析数据
    const jsonData: jsonType = JSON.parse(responseData.result.toString())
    //获取判断
    if (jsonData.code === 200) {
      prompt.showToast({
        message:jsonData.message,
        duration: 2000
      })
      AppStorage.SetOrCreate<userType>("userInfo",jsonData.data)
      this.pathStack.pushPathByName("LayoutPage",null,false)

      // PersistentStorage   9版本之前能够使用    12版本以后变更到data_preferences这个版本
      const preferences=await data_Preferences.getPreferences(getContext(),"userInfo")
      //最好保存成一个字符窜类型  string        " {"username":"zhangsan","password":123456}  "
      await preferences.put("userInfo",JSON.stringify(jsonData.data))
      //提交  创建文件，保存数据
      await preferences.flush()


    } else {
      prompt.showToast({
        message:jsonData.message,
        duration: 2000
      })
    }





  }
}












// import { AppStorageV2 } from '@kit.ArkUI';
// //登入界面
// @Builder
// export function LoginPageBuilder(){
//   LoginPage()
// }
//
// @Component
// struct LoginPage {
//   pathStack: NavPathStack = new NavPathStack();
//
//
//   build() {
//     NavDestination(){
//       Column() {
//         Image($r('app.media.logo1'))
//           .width(100)
//           .margin({bottom:10,top:60})
//         Text('登录界面')
//           .fontSize(20)
//           .margin({bottom:5})
//         Text('登录账号以使用更多服务')
//           .fontSize(15)
//           .margin({bottom: 50})
//
//         TextInput({placeholder: '请输入用户名'})
//           .height(40)
//           .margin(10)
//         TextInput({placeholder: '请输入密码'})
//           .type(InputType.Password)
//           .height(40)
//           .margin({ top:10,left:10 ,bottom:10,right:10})
//         Row(){
//           Text('短信验证码登录')
//             .fontSize(12)
//             .fontColor('#2E86C1')
//             .margin({right:100})
//           Text('忘记密码')
//             .margin({left: 60})
//             .fontSize(12)
//             .fontColor('#2E86C1')
//         }.margin({bottom:40})
//         // Toggle({type:ToggleType.Button,isOn:true}) {
//         //   Text('登入')
//         //     .fontColor('#182431')
//         //     .fontSize(20)
//         // }.width(300).height(40).margin({bottom:10})
//         // Toggle({type:ToggleType.Button,isOn:false}) {
//         //   Text('注册账号')
//         //     .fontSize(20)
//         //     .fontColor('#182431')
//         // }.width(300).height(40).margin({bottom:130})
//         Button() {
//           Text('登录')
//             .fontColor(Color.White)
//             .fontWeight(FontWeight.Bold)
//             .fontSize(30)
//
//         }
//         .type(ButtonType.Capsule)
//         .margin({bottom:10})
//         .backgroundColor('#2E86C1')
//         .width(260)
//         .height(40)
//         .onClick(() => {
//           this.pathStack.replacePathByName('RegisterPage',null,false)
//         })
//
//         Button() {
//           Text('注册账号')
//             .fontColor(Color.White)
//             .fontWeight(FontWeight.Bold)
//             .fontSize(30)
//
//         }
//         .type(ButtonType.Capsule)
//         .margin({bottom:50})
//         .backgroundColor('#7FBADF')
//         .width(260)
//         .height(40)
//         .onClick(() => {
//           this.pathStack.replacePathByName('LoginPage',null,false)
//         })
//
//
//
//
//         Text('其他登录方式')
//           .fontSize(10)
//           .margin({bottom:12})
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
//
//       }
//       .backgroundImage($r('app.media.2'))
//       .backgroundImageSize(ImageSize.Cover)
//       .height('100%')
//       .width('100%')
//       .padding(16)
//       .alignItems(HorizontalAlign.Center)
//     }
//     .onReady((context: NavDestinationContext) => {
//       this.pathStack = context.pathStack;
//     })
//
//
//
//   }
// }

