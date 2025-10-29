import { AppStorageV2, prompt } from "@kit.ArkUI"
import { jsonType, userType } from "../../modules/UserInfo"
import {http} from '@kit.NetworkKit'
import { BASE_URL } from "../../modules/config"
import { FloatingBall } from "../../modules/FloatingBall"


interface weatherType{
  temperature: string,
  humidity: string,
  weather: string,
  windDir:string
}
interface weatherJson{
  code:number,
  data:weatherType,
  message:string
}

// pages/home/HomePage.ets
@Component
export struct home {
  // 模拟数据（可以后期改成动态数据）
  @State temperature: string = ""
  @State humidity: string = ""
  @State gasConcentration: string = "正常"
  @State weather: string = ""
  @State selectActive: string = " "


  aboutToAppear(): void {
    this.getWeatherInfo()
  }

  async getWeatherInfo() {
    // http 请求的对象  请求外部路由的
    let httpRequest = http.createHttp()
    // 发送请求
    const responseData = await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/weather`,
      {
        method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
        // 开发者根据自身业务需要添加header字段。
        header: {
          'Content-Type': 'application/json'
        },
        expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
      }
    )
    console.log(responseData.result.toString())
    const weatherData:weatherJson= JSON.parse(responseData.result.toString())
    this.temperature=weatherData.data.temperature+"℃"
    this.weather=weatherData.data.weather
    this.humidity=weatherData.data.humidity+"%"
    // if(responseData.result.toString()==='true'){
    //   prompt.showToast({ message: '设备添加成功', duration: 2000 })
    // }else{
    //   prompt.showToast({ message: '设备添加失败', duration: 2000 })
    // }
  }

  pageStack: NavPathStack = AppStorageV2.connect(NavPathStack,'navStack',()=>new NavPathStack())!

  build() {
    Stack(){
      Column({ space: 10 }) {
        // 顶部：家庭环境信息
        Column({ space: 6 }) {
          Text("家庭环境监测")
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333')
          Row({ space: 20 }) {
            this.infoCard("温度", () => this.temperature, "🌡️")
            this.infoCard("湿度",  () => this.humidity, "💧")
            this.infoCard("气体",  () => this.gasConcentration, "🧪")
            this.infoCard("天气", () =>  this.weather, "☀️")
          }
        }
        .width('100%')
        .padding(6)
        .backgroundColor('#F4F6F8')
        .borderRadius(16)

        // 中间：房间控制版块
        Column() {
          Text("房间控制")
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .padding({ bottom: 6 })
          //grid:网格  几行几列
          Grid() {
            GridItem() {
              this.roomCard("厨房", "🍳", "#FFEFD5")
            }
            .onClick(()=>{
              const userData = AppStorage.get<userType>("userInfo")
              if (userData != null) {
                this.pageStack.pushPathByName("KitchenPage",null,false)
              } else {
                prompt.showToast({ message: "用户未登录" })
              }

            })

            GridItem() {
              this.roomCard("卧室", "🛏️", "#E6E6FA")
            }
            .onClick(()=>{
              const userData = AppStorage.get<userType>("userInfo")
              if (userData != null) {
                this.pageStack.pushPathByName("BedroomPage",null,false)
              } else {
                prompt.showToast({ message: "用户未登录" })
              }

            })

            GridItem() {
              this.roomCard("卫生间", "🚿", "#E0FFFF")
            }
            .onClick(()=>{
              const userData = AppStorage.get<userType>("userInfo")
              if (userData != null) {
                this.pageStack.pushPathByName("ToiletPage",null,false)
              } else {
                prompt.showToast({ message: "用户未登录" })
              }

            })

            GridItem() {
              this.roomCard("阳台", "🌿", "#FFFACD")
            }
            .onClick(()=>{
              const userData = AppStorage.get<userType>("userInfo")
              if (userData != null) {
                this.pageStack.pushPathByName("BalconyPage",null,false)
              } else {
                prompt.showToast({ message: "用户未登录" })
              }

            })

          }
          .columnsTemplate("1fr 1fr") // 两列
          .rowsTemplate('1fr 1fr')  //两行
          .columnsGap(12)  //列间距
          .rowsGap(10)  //行间距
          .width('100%')
        }
        .padding(10)
        .height(330)
        .backgroundColor('#FFFFFF')
        .borderRadius(16)
        .shadow({ radius: 6, color: '#ccc' })

        // 底部：模式选择
        Column({ space: 12 }) {
          Text("智能模式")
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
          Row({ space: 8 }) {
            this.modeButton("goHome", "🏠 回家模式", "#DBDBDB")
            this.modeButton("leaveHome", "🚗 离家模式", "#DBDBDB")
            this.modeButton("sleepHome", "🌙 睡眠模式", "#DBDBDB")
          }
        }
        .padding(16)
        .width('100%')
        .backgroundColor('#F4F6F8')
        .borderRadius(16)

      }
      .width('100%')
      .height('100%')
      .padding(20)
      // .backgroundColor('#FAFAFA')
      .backgroundImage($r('app.media.2'))
      .backgroundImageSize(ImageSize.Cover)
      // .backgroundBlurStyle(BlurStyle.BACKGROUND_THIN)
      .justifyContent(FlexAlign.SpaceBetween)

      FloatingBall()
    }

  }

  // 环境信息卡片
  @Builder
  private infoCard(title: string, getValue: () => string, icon: string) {
    Column({ space: 4 }) {
      Text(icon).fontSize(24)
      Text(title).fontSize(14).fontColor('#666')
      Text(getValue()).fontSize(16).fontWeight(FontWeight.Medium)
    }
    .width('22%')
    .padding(8)
    .backgroundColor('#FFFFFF')
    .borderRadius(12)
    .shadow({ radius: 3, color: '#DDD' })
    .alignItems(HorizontalAlign.Center)
  }

  // 房间卡片    @Builder
  @Builder
  private roomCard(name: string, icon: string, bgColor: string) {
    Column() {
      Text(icon).fontSize(32)
      Text(name).fontSize(16).fontColor('#333')
    }
    .width('100%')
    .height(120)
    .backgroundColor(bgColor)
    .borderRadius(16)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .shadow({ radius: 5, color: '#CCC' })
  }

  // 模式按钮
  @Builder
  private modeButton(name: string, text: string,color: string) {
    Button(text)
      .backgroundColor(this.selectActive == name ? "#4CAf30" : color)
      .fontColor('#FFF')
      .borderRadius(30)
      .padding({
        left: 5,
        right: 5,
        top: 10,
        bottom: 10
      })
      .fontSize(16)
      .onClick(() => {
        const userData = AppStorage.get<userType>("userInfo")
        if (userData != null) {
          this.selectActive = name
          prompt.showToast({ message: `${text} 已开启` })
          this.homeModule()
        } else {
          prompt.showToast({ message: "用户未登录" })
        }

      })
  }

  async homeModule() {

    // http 请求的对象  请求外部路由的
    let httpRequest = http.createHttp()
    // 发送请求
    const responseData = await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/homeModule?module=` + this.selectActive,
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