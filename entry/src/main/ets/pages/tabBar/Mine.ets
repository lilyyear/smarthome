import { AppStorageV2, router } from '@kit.ArkUI';
import { userType } from '../../modules/UserInfo';
import data_Preferences from '@ohos.data.preferences';
// interface user {
//   avatar: string;
//   username: string;
//   password:string;
//   email: string;
//   phoneNumber: string;
// }
//
// @Component
// export struct mine {
//   @State isLogin: boolean = false
//
//   // 模拟用户数据
//   private userInfo: user = {
//     avatar: '',
//     username: '',
//     password: '',
//     email: '',
//     phoneNumber: '',
//   }
//   //获取一个共享的路由跳转对象即可 pathStack
//   pathStack: NavPathStack = AppStorageV2.connect(NavPathStack, 'navStack', () => new NavPathStack())!
//
//   alterUserInfo() {
//     const userData = AppStorage.get<userType>("userInfo")
//     if (userData != null){
//       this.userInfo.username = userData?.username!
//       this.userInfo.avatar = userData?.avatar!
//       this.userInfo.email = userData?.email!
//       this.userInfo.phoneNumber = userData?.phoneNumber!
//
//       this.isLogin = true
//     }
//
//   }
//   //页面加载的时候该方法就执行
//   aboutToAppear(): void {
//     this.alterUserInfo()
//   }
//
//   //退出登录
//   async turnoff(){
//     this.isLogin = false
//     AppStorage.set("userInfo",null)
//     const preferences=await data_Preferences.getPreferences(getContext(),"userInfo")
//     preferences.delete("userInfo");
//     await preferences.flush();
//   }
//   build() {
//       Column({ space: 16 }) {
//         // 顶部头像与昵称
//         if (this.isLogin) {
//           Column({ space: 10 }) {
//             Image(this.userInfo.avatar)
//               .width(100)
//               .height(100)
//               .borderRadius(50)
//               .margin({ top: 40 })
//             Text(this.userInfo.username)
//               .fontSize(22)
//               .fontWeight(FontWeight.Bold)
//             Text(this.userInfo.email)
//               .fontSize(16)
//               .fontColor(Color.Gray)
//           }
//           .alignItems(HorizontalAlign.Center)
//         } else {
//           Column({ space: 12 }) {
//             Image($r('app.media.touxiang'))
//               .width(100)
//               .height(100)
//               .borderRadius(50)
//               .margin({ top: 40 })
//             Text('未登录')
//               .fontSize(20)
//               .fontColor(Color.Gray)
//           }
//           .alignItems(HorizontalAlign.Center)
//         }
//
//         // 分割线
//         Divider().strokeWidth(1).color('#E0E0E0').margin({ top: 20 })
//
//         // 信息卡片
//         if (this.isLogin) {
//           Column({ space: 10 }) {
//             this.InfoCard('用户', this.userInfo.username)
//             this.InfoCard('邮箱', this.userInfo.email)
//             this.InfoCard('电话', this.userInfo.phoneNumber)
//             Button('退出登录')
//               .backgroundColor('#FF6666')
//               .fontColor(Color.White)
//               .width('70%')
//               .margin({ top: 20 })
//               .onClick(() => {
//                 this.turnoff()
//                 // this.isLogin = true
//                 // AppStorage.set("userInfo",null)
//               })
//           }
//           .alignItems(HorizontalAlign.Center)
//         } else {
//           Column({ space: 10 }) {
//             Button('登录')
//               .width('70%')
//               .height(50)
//               .fontSize(18)
//               .backgroundColor('#007DFF')
//               .fontColor(Color.White)
//               .borderRadius(12)
//               .onClick(() => {
//                 this.pathStack.pushPathByName("LoginPage",null,false)
//               })
//             Button('注册')
//               .width('70%')
//               .height(50)
//               .fontSize(18)
//               .backgroundColor('#00C351')
//               .fontColor(Color.White)
//               .borderRadius(12)
//               .onClick(()=>{
//                 this.pathStack.pushPathByName("RegisterPage",null,false)
//               })
//           }
//           .alignItems(HorizontalAlign.Center)
//           .margin({ top: 20 })
//         }
//       }
//       .width('100%')
//       .height('100%')
//       .backgroundColor('#FAFAFA')
//       .alignItems(HorizontalAlign.Center)
//
//
//   }
//
//   @Builder
//   InfoCard(label: string, value: string) {
//     Row() {
//       Text(label)
//         .fontSize(16)
//         .width('30%')
//         .fontColor(Color.Gray)
//       Text(value)
//         .fontSize(16)
//         .fontWeight(FontWeight.Medium)
//         .width('70%')
//         .textAlign(TextAlign.End)
//     }
//     .padding(12)
//     .backgroundColor(Color.White)
//     .borderRadius(10)
//     .width('85%')
//     .shadow({ radius: 4, color: '#E0E0E0' })
//   }
// }


interface SceneInfo {
  name: string
  description: string
  type: string
  isActive: boolean
}
@Entry
@Component

struct mine {
  @State private totalDevices: number = 4
  @State private totalRooms: number = 3
  @State private hasUnreadMsg: boolean = true
  @State private currentHomeName: string = '幸福之家'
  @State private sharedMembers: number = 3
  @State private isLoading: boolean = false
  @State private favoriteScene: SceneInfo = {
    name: '回家模式',
    description: '开启灯光、空调、窗帘',
    type: 'home',
    isActive: true
  }

  aboutToAppear() {
    this.loadUserData()
  }

  loadUserData() {
    throw new Error('Method not implemented.');
  }

  build() {
    Scroll(){
      Column(){
        // 顶部核心信息区
        this.buildHeaderSection()

        // 功能管理区列表
        this.buildFunctionList()

        // 设置与支持区
        this.buildSettingsSection()

      }
      .backgroundColor("#F5F5F7")
      .width('100%')
      .height('100%')
    }
    .onScrollEdge((edge: number) => {
      if (edge ===0) {
        console.log('滚动到顶部')
      }else if (edge === 1) {
        console.log('滚动到底部')
      }
    })

  }
  @Builder
  buildHeaderSection() {
    Column()
      .width('100%')
      .backgroundColor('#007AFF')
      .padding({ top: 30, bottom: 20, left: 20, right: 20 })
    // 用户信息行
      this.buildUserInfoRow()

      // 家庭管理
      this.buildHomeManagementRow()

      // 当前家庭状态提示
      Text(`当前家庭共享成员: ${this.sharedMembers}人`)
        .fontSize(12)
        .fontColor('#E0E0E0')
        .margin({ top: 5 })

      // 智能场景快捷入口
      this.buildQuickSceneCard()

  }

  // 构建用户信息行
  @Builder
  buildUserInfoRow() {
    Row() {
      // 用户头像
      Image($r('app.media.touxiang'))
        .width(80)
        .height(80)
        .borderRadius(40)
        .objectFit(ImageFit.Cover)
        .onClick(() => {
          router.pushUrl({ url: 'pages/PersonalHomePage' })
        })


      Column() {
        Text('鸿蒙5智慧家居')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')

        Text('鸿蒙账号 | ID:10086')
          .fontSize(14)
          .fontColor('#E0E0E0')
          .margin({ top: 5 })
      }
      .margin({ left: 15 })
      .width('auto')

      // 消息图标
      Badge({
        count: this.hasUnreadMsg ? 1 : 0,
        position: BadgePosition.RightTop,
        maxCount: 99,
        style: { color: '#FF3B30', borderColor: '#007AFF', borderWidth: 2 }
      }) {
        Image($r('app.media.ic_message'))
          .width(24)
          .height(24)
          .fillColor('#FFFFFF')
          .onClick(() => {
            router.pushUrl({ url: 'pages/MessageCenterPage' })
          })
      }
      .margin({ left: 'auto' })

  }

}