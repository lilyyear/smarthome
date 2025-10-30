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

export struct mine {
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
    Column(){
      // 用户信息行
      this.buildUserInfoRow()

      // 家庭管理
      this.buildHomeManagementRow()

      // 当前家庭状态提示
      Text(`当前家庭共享成员: ${this.sharedMembers}人`)
        .fontSize(12)
        .fontColor('#E0E0E0')
        .margin({ top: 5 })

    }
    .width("100%")
    .backgroundImage($r("app.media.background1"))
    .padding({ top: 30, bottom: 20, left: 20, right: 20 })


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
  // 构建家庭管理行
  @Builder
  buildHomeManagementRow() {
    Row() {
      Column() {
        Text(this.currentHomeName)
          .fontSize(16)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Medium)

        Text('点击查看家庭详情')
          .fontSize(12)
          .fontColor('#E0E0E0')
          .margin({ top: 2 })
      }
      .width('auto')  // 使用 width('auto') 代替 mainAxisSize

      Button('管理')
        .fontSize(14)
        .fontColor('#007AFF')
        .backgroundColor('#FFFFFF')
        .borderRadius(15)
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .margin({ left: 'auto' })
        .onClick(() => {
          router.pushUrl({ url: 'pages/HomeManagementPage' })
        })
    }
    .width('100%')
    .margin({ top: 15 })
  }



  // 构建通用列表项
  @Builder
  buildListItem(icon: Resource, title: string, subtitle: string, targetPage: string) {
    ListItem() {
      Row() {
        Image(icon)
          .width(24)
          .height(24)
          .fillColor('#007AFF')

        Column() {
          Text(title)
            .fontSize(16)
            .fontColor('#1D1D1F')

          if (subtitle) {
            Text(subtitle)
              .fontSize(12)
              .fontColor('#999999')
              .margin({ top: 2 })
          }
        }
        .margin({ left: 15 })
        .width('auto')  // 使用 width('auto') 代替 mainAxisSize

        Image($r('app.media.ic_arrow_right'))
          .width(20)
          .height(20)
          .fillColor('#CCCCCC')
          .margin({ left: 'auto' })
      }
      .width('100%')
      .alignItems(VerticalAlign.Center)
    }
    .padding({ left: 20, right: 20, top: 16, bottom: 16 })
    .onClick(() => {
      router.pushUrl({ url: targetPage })
    })
  }

  // 构建功能管理列表
  @Builder
  buildFunctionList() {
    List() {
      this.buildListItem(
        $r('app.media.ic_find'),
        '我的设备',
        `${this.totalDevices}台`,
        'pages/MyDevicesPage'
      )

      this.buildListItem(
        $r('app.media.ic_room'),
        '房间管理',
        `${this.totalRooms}个`,
        'pages/RoomManagementPage'
      )

      this.buildListItem(
        $r('app.media.ic_scene'),
        '智能场景/自动化',
        '',
        'pages/ScenesPage'
      )
    }
    .margin({ top: 10 })
    .divider({ strokeWidth: 1, color: '#F5F5F5' })
  }

  // 构建设置与支持区
  @Builder
  buildSettingsSection() {
    List() {
      this.buildListItem(
        $r('app.media.ic_message'),
        '消息中心',
        this.hasUnreadMsg ? '1条未读' : '',
        'pages/MessageCenterPage'
      )

      this.buildListItem(
        $r('app.media.ic_settings'),
        '设置',
        '',
        'pages/SettingsPage'
      )
    }
    .margin({ top: 10 })
    .divider({ strokeWidth: 1, color: '#F5F5F5' })
  }

  // 执行场景方法
  private executeScene(sceneType: string) {
    console.log(`执行${sceneType}场景`)
  }
}