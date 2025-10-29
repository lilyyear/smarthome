
import { http } from '@kit.NetworkKit';
import { cloudCommon, cloudResPrefetch } from '@kit.CloudFoundationKit';
import { prompt } from '@kit.ArkUI';

// 跳转页面入口函数
@Builder
export function RescommendPageBuilder() {
  RescommendPage();
}
@Component
struct RescommendPage {
  pathStack: NavPathStack = new NavPathStack();
  @State username:string='tanjinbin'
  @State password:string='11111111111111'
  @State confirmPassword:string='11111111111111'
  @State email:string='222222222222'
  @State phoneNumber: string='11111111111111'

  build() {
    NavDestination() {
      Column({space:20}){
        Column(){
          // Image($r('app.media.zuchelogo'))
          //   .width('40%')
          Text('注册账号')
            .fontSize(30)
            .fontColor(Color.Gray)
        }
        Divider()
          .height(20)
          .color(Color.Blue)

        Column({space:10}){
          TextInput({placeholder:'请输入用户名称',text:this.username})
            .fontSize(20)
            .onChange((v) => this.username=v)
          //鼠标离焦事件或者手指
            .onBlur(()=> {
              //将来代码写在这里
              if (this.username.length<6){
                // console.log('我执行了')
                prompt.showToast({
                  message:'用户名长度不够',
                  duration:2000
                })
              }
            }
            )
          TextInput({placeholder:'请输入密码',text:this.password})
            .fontSize(20)
            .type(InputType.Password)
            .onChange((v) => this.password=v)
            .onBlur(()=> {
              //将来代码写在这里
              if (this.password.length <= 8) {
                // console.log('我执行了')
                prompt.showToast({
                  message: '密码长度不够',
                  duration: 2000
                })
              }
            }
            )

          TextInput({placeholder:'请再次输入密码',text:this.confirmPassword})
            .fontSize(20)
            .type(InputType.Password)
            .onChange((v) => this.confirmPassword=v)
            .onBlur(()=> {
              //将来代码写在这里
              if (this.password!==this.confirmPassword) {
                // console.log('我执行了')
                prompt.showToast({
                  message: '密码不相同',
                  duration: 2000
                })
              }
            }
            )
          TextInput({placeholder:'请输入emali账号',text:this.email})
            .fontSize(20)
            .onChange((v) => this.email=v)
            // .onBlur(()=> {
            //   //将来代码写在这里
            //   if (this.email) {
            //     // console.log('我执行了')
            //     prompt.showToast({
            //       message: '密码不相同',
            //       duration: 2000
            //     })
            //   }
            // }
            // )
          TextInput({placeholder:'请输入手机号',text:this.phoneNumber})
            .fontSize(20)
            .onChange((v) => this.phoneNumber=v)
            .onBlur(()=> {
              //将来代码写在这里
              if (this.phoneNumber.length==11) {
                // console.log('我执行了')
                prompt.showToast({
                  message: '手机号不符合要求',
                  duration: 2000
                })
              }
            }
            )

        }

        Button(){
          Text('注册')
            .fontSize(30)
            .fontColor(Color.White)
        }
        .width('50%')
        .height("7%")
        .onClick(() =>
          this.registerToServer()
        )

      }.justifyContent(FlexAlign.Center)
      .width('100%')
      .height('100%')
    }
    // .title('PageOne')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }

  //把用户注册的信息拿到，并把这些信息发送到后台
  registerToServer(){
    // console.log(this.username)
    // console.log(this.password)
    // console.log(this.confirmPassword)
    if (this.username.length<6||this.password.length<=8||this.password!==this.confirmPassword){
      prompt.showToast({
        message:'用户名或密码不符合要求',
        duration:3000
      });
      return
    }

    //http请求的对象 请求外部路由的
    let httpRequest = http.createHttp();
    //发送请求
    httpRequest.request(    //返送请求：可以添加返回值，用来查看用户信息(回调函数)
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      'http://192.168.31.155:8000/api/register',
      {
        method: http.RequestMethod.POST, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
        // 开发者根据自身业务需要添加header字段。
        header: {
          'Content-Type': 'application/json'
        },
        // 当使用POST请求时此字段用于传递请求体内容，具体格式与服务端协商确定。
        extraData: {
          username:this.username,
          password:this.password,
          confirmPassowrd:this.confirmPassword,
          email:this.email,
          phoneNumber:this.phoneNumber
        },
        expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
      }
    )//,(err,data)
  }
}
