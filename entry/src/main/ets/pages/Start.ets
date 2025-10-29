// 跳转页面入口函数
@Builder
export function StartPageBuilder() {
  StartPage();
}

@Component
struct StartPage {
  //定义变量 @State：该变量是否被页面使用，是否动态需要改变
  //定义一个方法 倒计时方法
  @State countData:number = 5
  private interID: number = -1
  countSub(){
    this.interID = setInterval(()=>{
      if (this.countData>1) {
        this.countData--
      }else {
        clearInterval(this.interID)
        this.pathStack.replacePathByName('LayoutPage',null,false)

      }
    },1000)
  }
  aboutToAppear(): void {
    this.countSub()
  }
  pathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Stack({alignContent:Alignment.TopEnd}) {
        Image($r("app.media.guanggao"))
          .width("100%")
          .height("100%")

        Text('跳过' + this.countData)
          .fontColor('#fff')
          .border({width:1,radius:10})
          .backgroundColor("#B2A496")
          .padding(5)
          .margin(10)
          .onClick(()=>{
            clearInterval(this.interID)
            this.pathStack.replacePathByName('LayoutPage',null,false)
          })

      }
    }
    // .title('StartPage')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}