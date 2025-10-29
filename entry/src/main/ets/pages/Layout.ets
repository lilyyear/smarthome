import {ai} from "./tabBar/AI";
import {device} from "./tabBar/Device"
import {home} from "./tabBar/Home"
import {mine} from "./tabBar/Mine"
import data_Preferences from '@ohos.data.preferences';
import { userType } from "../modules/UserInfo";

// 跳转页面入口函数

@Builder
export function LayoutPageBuilder( ) {
  LayoutPage();

}

interface tarBarType{
  text:string,
  icon:ResourceStr
}


@Component
struct LayoutPage {
  pathStack: NavPathStack = new NavPathStack();


  aboutToAppear(): void {
    this.getUserInfo()
  }

  //当登录成功，首次进入到layout页面的时候，我们需从本地文件中，把用户信息读取出来
  async  getUserInfo():Promise<Record<string,userType> | null> {
    const preferences=await data_Preferences.getPreferences(getContext(),"userInfo")
    // ⚠ 鸿蒙5 (API 12) 中 prefs.get() 是回调式
    return new Promise(() => {
      preferences.get('userInfo','', (err, value) => {
        if (err) {
          console.error('读取用户信息失败:', err);
          return;
        }
        if (value && typeof value === 'string' && value !== '') {
          // ✅ 把字符串解析成对象再返回
          const userObj:userType = JSON.parse(value);
          AppStorage.setOrCreate<userType>("userInfo",userObj)
        }
      });
    });
  }

  tarBarClass:tarBarType[]=[
    {text:"首页",icon:$r('app.media.ic_recommend')},
    {text:"设备",icon:$r('app.media.ic_find')},
    {text:"AI",icon:$r('app.media.ic_moment')},
    {text:"我的",icon:$r('app.media.ic_mine')}
  ]
  @State currentIndex:number = 0
  @Builder tarBarDesign(item:tarBarType,index:number){
    Column({space:5}){
      Image(item.icon)
        .width(24)
        .fillColor(this.currentIndex==index?Color.Pink:Color.Gray)

      Text(item.text)
        .fontColor(this.currentIndex==index?Color.Pink:Color.Gray)
    }
  }

  build() {
    NavDestination() {

      Tabs({ barPosition: BarPosition.End }){
        ForEach(this.tarBarClass,(item:tarBarType,index:number)=>{
          TabContent() {
            if (this.currentIndex == 0) {
              home()
            } else if (this.currentIndex == 1) {
              device()
            } else if (this.currentIndex == 2) {
              ai()
            } else if (this.currentIndex == 3) {
              mine()
            }
          }
          .tabBar(this.tarBarDesign(item,index))
        })
      }
      .onChange((index:number)=>{
        this.currentIndex=index;
      })
    }
    // .title('StartPage')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}