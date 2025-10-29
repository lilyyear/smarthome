import display from '@ohos.display';
import { AppStorageV2 } from '@kit.ArkUI';

@Component
export struct FloatingBall {
  @State offsetX: number = 300;
  @State offsetY: number = 600;
  private startX: number = 0;
  private startY: number = 0;
  private screenWidth: number = 0;
  pathStack: NavPathStack = AppStorageV2.connect(NavPathStack, 'navStack', () => new NavPathStack())!
  async aboutToAppear() {
    // 获取屏幕真实宽度（vp单位）
    const disp = await display.getDefaultDisplay();
    this.screenWidth = px2vp(disp.width);
  }

  build() {
    Image($r('app.media.floatBall'))
      .width(60)
      .height(60)
      .borderRadius(30)
      .position({ x: this.offsetX, y: this.offsetY })
      .backgroundColor('#00AEEF')
      .opacity(0.9)
      .onTouch((event: TouchEvent) => this.handleTouch(event))
      .onClick(() => {
       // console.info('点击悬浮球，跳转AI页面');AiPage
          this.pathStack.pushPathByName("AiPage",null,false)
      })
  }

  private handleTouch(event: TouchEvent) {
    let touch = event.touches[0];
    switch (event.type) {
      case TouchType.Down:
        this.startX = touch.screenX - this.offsetX;
        this.startY = touch.screenY - this.offsetY;
        break;

      case TouchType.Move:
        this.offsetX = touch.screenX - this.startX;
        this.offsetY = touch.screenY - this.startY;
        break;

      case TouchType.Up:
        // 自动吸附边界
        if (this.offsetX + 30 > this.screenWidth / 2) {
          this.offsetX = this.screenWidth - 60; // 吸附右边
        } else {
          this.offsetX = 0; // 吸附左边
        }
        break;
    }
  }
}
