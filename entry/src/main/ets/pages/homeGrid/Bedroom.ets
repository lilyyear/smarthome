import { prompt, PromptAction } from "@kit.ArkUI";
import {http} from '@kit.NetworkKit'
import { DeviceType, DialogButton, DialogOptions, DialogResult } from "../../modules/UserInfo";

import promptAction from '@ohos.promptAction';
import { BASE_URL } from "../../modules/config";

@Builder
export function BedroomBuilder(){
  Bedroom();
}

interface deviceType {
  deviceId: number;
  deviceName: string;
  deviceStatus: boolean;
  deviceIcon:string;
  deviceType:number
}

interface GeneratedTypeLiteralInterface_1 {
  index: number;
}

@Component
struct Bedroom {
  pathStack: NavPathStack = new NavPathStack();
  @State devices: deviceType[] = []

  @State newDeviceName: string = ''
  @State ImageIcon:string = ''
  @State deviceTypes:string[] = ['台灯', '吊灯', '空调', '加湿器', '风扇']
  @State selectedDeviceType:string = ''
  @State showDeleteDialog: boolean = false
  @State deleteDeviceId:number = -1


  showDeviceTypeDialog() {
    // 1. 为map返回的对象显式指定类型
    const typeButtons: DialogButton[] = this.deviceTypes.map(type => {
      // 显式声明对象为DialogButton类型
      const button: DialogButton = {
        text: type,
        color: this.selectedDeviceType === type ? '#007DFF' : '#333333'
      };
      return button;
    });

    // 2. 为弹窗配置对象显式指定类型
    const dialogOptions: DialogOptions = {
      title: '选择设备类型',
      message: '请选择要添加的设备',
      buttons: typeButtons
    };

    // 3. 调用弹窗时指定结果类型
    promptAction.showDialog(dialogOptions)
      .then((result: DialogResult) => {
        this.selectedDeviceType = this.deviceTypes[result.index];
        this.newDeviceName = this.selectedDeviceType;
      })
      .catch((err: Error) => {
        console.error('弹窗错误:', err);
      });
  }

  async addDevice() {
    if (this.newDeviceName.trim() === '') {
          prompt.showToast({ message: '设备名称不能为空', duration: 2000 })
          return
        }
    //下拉框判断
    if(this.newDeviceName.match("灯")){
      this.ImageIcon='https://pic.90sheji.com/design/03/55/43/29/5d2c4218a05b3.png'
    }
    if(this.newDeviceName.match("空调")){
      this.ImageIcon='https://t8.baidu.com/it/u=3286470310,304814872&fm=193'
    }
    if(this.newDeviceName.match("加湿器")){
      this.ImageIcon='https://d00.paixin.com/thumbs/1620766/13446298/staff_1024.jpg'
    }
    //先进行汉字的编码
    let encodedName = encodeURIComponent(this.newDeviceName);
    // http 请求的对象  请求外部路由的
    let httpRequest = http.createHttp()
    // 发送请求
    const responseData = await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/addBedroom?deviceType=1&newDeviceName=`+encodedName+"&IconImage="+this.ImageIcon,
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

    if(responseData.result.toString()==='true'){
      prompt.showToast({ message: '设备添加成功', duration: 2000 })
      this.getBedroom();
    }else{
      prompt.showToast({ message: '设备添加失败', duration: 2000 })
    }

  }

  async deleteDevice(id: number) {
    console.log("删除的Id是："+id)

    // http 请求的对象  请求外部路由的
    let httpRequest = http.createHttp()
    // 发送请求
    const responseData = await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/DeleteBedroom?deviceId=`+id,
      {
        method: http.RequestMethod.DELETE, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
        // 开发者根据自身业务需要添加header字段。
        header: {
          'Content-Type': 'application/json'
        },
        expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
      }
    )

    console.log(responseData.result.toString())

    if(responseData.result.toString()==='true'){
      prompt.showToast({ message: '设备删除成功', duration: 2000 })
      this.getBedroom();
    }else{
      prompt.showToast({ message: '设备删除失败', duration: 2000 })
    }
  }
  //控制设备：开与关
  toggleDevice(id: number) {
    this.devices = this.devices.map(d => {
      if (d.deviceId === id) {
        d.deviceStatus = !d.deviceStatus
      }
      return d
    })
  }

  //
  async getBedroom(){
    // http 请求的对象  请求外部路由的
    let httpRequest = http.createHttp()
    // 发送请求
    const responseData = await httpRequest.request(
      // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
      `${BASE_URL}/api/DeviceBedroom?deviceType=1`,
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
    const jsonData:DeviceType = JSON.parse(responseData.result.toString())
      //赋值
    this.devices=jsonData.data
  }

  aboutToAppear(): void {
    this.getBedroom()
  }
  build() {
    NavDestination() {
      Column({ space: 16 }) {
        // 顶部标题
        Text('卧室设备控制')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 20 })

        // 输入添加区域
        Row({ space: 10 }) {
          TextInput({ placeholder: '请输入设备名称', text: this.newDeviceName })
            .width('70%')
            .onChange(v => this.newDeviceName = v)
            .backgroundColor('#ffffff')
            .borderRadius(8)
            .padding(8)
          Button('添加')
            .backgroundColor('#007DFF')
            .fontColor('#ffffff')
            .borderRadius(8)
            .onClick(() => this.addDevice())
        }
        .padding({ left: 16, right: 16 })

        // 设备列表
        List() {
          ForEach(this.devices, (device:deviceType) => {
            ListItem() {
              Row({ space:10 }) {
                //图片
                Image(device.deviceIcon)
                  .width(40)
                  .height(40)
                Text(device.deviceName)
                  .fontSize(20)
                  .width('40%')
                //滑块  开关
                Toggle({ type: ToggleType.Switch, isOn: device.deviceStatus })
                  .onChange(() => this.toggleDevice(device.deviceId))
                  .width(60)
                  .height(30)
                Button('删除')
                  .backgroundColor('#FF4D4F')
                  .fontColor('#fff')
                  .borderRadius(8)
                  .onClick(() => this.deleteDevice(device.deviceId))
              }
              .padding(10)
              .borderRadius(12)
            }
            .height(80)
          }, (device:deviceType) => device.deviceId.toString())
        }
        .height('65%')
        .margin({ top: 10 })

        // 底部提示
        Text('长按删除或可随时添加新设备')
          .fontSize(14)
          .fontColor('#999999')
          .margin({ bottom: 20 })
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F0F2F5')
      .padding(16)
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}

//下拉框、dialog框，删除加一个点击确定删除


// import { prompt } from "@kit.ArkUI";
// import {http} from '@kit.NetworkKit'
// @Builder
// export function BedroomBuilder(){
//   Bedroom();
// }
//
// interface deviceType {
//   deviceId: number;
//   deviceName: string;
//   deviceStatus: boolean;
//   deviceIcon:string;
//   deviceType:number
// }
//
// @Component
// struct Bedroom {
//   pathStack: NavPathStack = new NavPathStack();
//   @State devices: deviceType[] = []
//
//   @State newDeviceName: string = ''
//   @State ImageIcon:string = ''
//
//
//   async addDevice() {
//     if (this.newDeviceName.trim() === '') {
//           prompt.showToast({ message: '设备名称不能为空', duration: 2000 })
//           return
//         }
//     //下拉框判断
//     if(this.newDeviceName==="灯"){
//       this.ImageIcon=''
//     }
//     if(this.newDeviceName==="空调"){
//       this.ImageIcon=''
//     }
//     if(this.newDeviceName==="加湿器"){
//       this.ImageIcon=''
//     }
//
//     // http 请求的对象  请求外部路由的
//     let httpRequest = http.createHttp()
//     // 发送请求
//     const responseData = await httpRequest.request(
//       // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
//       "http://192.168.24.131:8000/api/Addbedroom?deviceType=1&newDeviceName="+this.newDeviceName+"&iconImage"+this.ImageIcon ,
//       {
//         method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
//         // 开发者根据自身业务需要添加header字段。
//         header: {
//           'Content-Type': 'application/json'
//         },
//         expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
//       }
//     )
//
//     console.log(responseData.result.toString())
//
//     if(responseData.result.toString()==='True'){
//       prompt.showToast({ message: '设备添加成功', duration: 2000 })
//       this.getBedroom();
//     }else{
//       prompt.showToast({ message: '设备添加失败', duration: 2000 })
//     }
//
//   }
//
//   getBedroom() {
//     throw new Error("Method not implemented.");
//   }
//
//   async deleteDevice(id: number) {
//
//     // http 请求的对象  请求外部路由的
//     let httpRequest = http.createHttp()
//     // 发送请求
//     const responseData = await httpRequest.request(
//       // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
//       "http://192.168.24.131:8000/api/Deletebedroom?deviceType=1" ,
//       {
//         method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
//         // 开发者根据自身业务需要添加header字段。
//         header: {
//           'Content-Type': 'application/json'
//         },
//         expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
//       }
//     )
//
//     console.log(responseData.result.toString())
//
//     if(responseData.result.toString()==='True'){
//       prompt.showToast({ message: '设备删除成功', duration: 2000 })
//       this.getBedroom();
//     }else{
//       prompt.showToast({ message: '设备删除失败', duration: 2000 })
//     }
//   }
//   //控制设备：开与关
//   toggleDevice(id: number) {
//     this.devices = this.devices.map(d => {
//       if (d.deviceId === id) {
//         d.deviceStatus = !d.deviceStatus
//       }
//       return d
//     })
//   }
//   build() {
//     NavDestination() {
//       Column({ space: 16 }) {
//         // 顶部标题
//         Text('卧室设备控制')
//           .fontSize(26)
//           .fontWeight(FontWeight.Bold)
//           .margin({ top: 20 })
//
//         // 输入添加区域
//         Row({ space: 10 }) {
//           TextInput({ placeholder: '请输入设备名称', text: this.newDeviceName })
//             .width('70%')
//             .onChange(v => this.newDeviceName = v)
//             .backgroundColor('#ffffff')
//             .borderRadius(8)
//             .padding(8)
//           Button('添加')
//             .backgroundColor('#007DFF')
//             .fontColor('#ffffff')
//             .borderRadius(8)
//             .onClick(() => this.addDevice())
//         }
//         .padding({ left: 16, right: 16 })
//
//         // 设备列表
//         List() {
//           ForEach(this.devices, (device:deviceType) => {
//             ListItem() {
//               Row({ space:10 }) {
//                 //图片
//                 Image(device.deviceIcon)
//                   .width(40)
//                   .height(40)
//                 Text(device.deviceName)
//                   .fontSize(20)
//                   .width('40%')
//                 //滑块  开关
//                 Toggle({ type: ToggleType.Switch, isOn: device.deviceStatus })
//                   .onChange(() => this.toggleDevice(device.deviceId))
//                   .width(60)
//                   .height(30)
//                 Button('删除')
//                   .backgroundColor('#FF4D4F')
//                   .fontColor('#fff')
//                   .borderRadius(8)
//                   .onClick(() => this.deleteDevice(device.deviceId))
//               }
//               .padding(10)
//               .borderRadius(12)
//             }
//             .height(30)
//           }, (device:deviceType) => device.deviceId.toString())
//         }
//         .height('65%')
//         .margin({ top: 10 })
//
//         // 底部提示
//         Text('长按删除或可随时添加新设备')
//           .fontSize(14)
//           .fontColor('#999999')
//           .margin({ bottom: 20 })
//       }
//       .width('100%')
//       .height('100%')
//       .backgroundColor('#F0F2F5')
//       .padding(16)
//     }
//     .onReady((context: NavDestinationContext) => {
//       this.pathStack = context.pathStack;
//     })
//   }
// }

//
// import { prompt } from "@kit.ArkUI";
// import {http} from '@kit.NetworkKit'
// import { DeviceType } from "../../modules/UserInfo";
//
// @Builder
// export function BedroomBuilder(){
//   Bedroom();
// }
//
// interface deviceType {
//   deviceId: number;
//   deviceName: string;
//   deviceStatus: boolean;
//   deviceIcon:string;
//   deviceType:number
// }
//
// @Component
// struct Bedroom {
//   pathStack: NavPathStack = new NavPathStack();
//   @State devices: deviceType[] = []
//
//   @State newDeviceName: string = ''
//   @State ImageIcon:string = ''
//
//   async addDevice() {
//     if (this.newDeviceName.trim() === '') {
//       prompt.showToast({ message: '设备名称不能为空', duration: 2000 })
//       return
//     }
//     //下拉框判断
//     if(this.newDeviceName.match("灯")){
//       this.ImageIcon='https://pic.90sheji.com/design/03/55/43/29/5d2c4218a05b3.png'
//     }
//     if(this.newDeviceName.match("空调")){
//       this.ImageIcon='https://t8.baidu.com/it/u=3286470310,304814872&fm=193'
//     }
//     if(this.newDeviceName.match("加湿器")){
//       this.ImageIcon='https://d00.paixin.com/thumbs/1620766/13446298/staff_1024.jpg'
//     }
//     //先进行汉字的编码
//     let encodedName = encodeURIComponent(this.newDeviceName);
//     // http 请求的对象  请求外部路由的
//     let httpRequest = http.createHttp()
//     // 发送请求
//     const responseData = await httpRequest.request(
//       // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
//       "http://192.168.24.131:8000/api/addBedroom?deviceType=1&newDeviceName="+encodedName+"&IconImage="+this.ImageIcon,
//       {
//         method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
//         // 开发者根据自身业务需要添加header字段。
//         header: {
//           'Content-Type': 'application/json'
//         },
//         expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
//       }
//     )
//
//     console.log(responseData.result.toString())
//
//     if(responseData.result.toString()==='true'){
//       prompt.showToast({ message: '设备添加成功', duration: 2000 })
//       this.getBedroom();
//     }else{
//       prompt.showToast({ message: '设备添加失败', duration: 2000 })
//     }
//
//   }
//
//   async deleteDevice(id: number) {
//     console.log("删除的Id是："+id)
//
//     // http 请求的对象  请求外部路由的
//     let httpRequest = http.createHttp()
//     // 发送请求
//     const responseData = await httpRequest.request(
//       // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
//       "http://192.168.24.131:8000/api/DeleteBedroom?deviceId="+id,
//       {
//         method: http.RequestMethod.DELETE, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
//         // 开发者根据自身业务需要添加header字段。
//         header: {
//           'Content-Type': 'application/json'
//         },
//         expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
//       }
//     )
//
//     console.log(responseData.result.toString())
//
//     if(responseData.result.toString()==='true'){
//       prompt.showToast({ message: '设备删除成功', duration: 2000 })
//       this.getBedroom();
//     }else{
//       prompt.showToast({ message: '设备删除失败', duration: 2000 })
//     }
//   }
//   //控制设备：开与关
//   toggleDevice(id: number) {
//     this.devices = this.devices.map(d => {
//       if (d.deviceId === id) {
//         d.deviceStatus = !d.deviceStatus
//       }
//       return d
//     })
//   }
//
//   //
//   async getBedroom(){
//     // http 请求的对象  请求外部路由的
//     let httpRequest = http.createHttp()
//     // 发送请求
//     const responseData = await httpRequest.request(
//       // 填写HTTP请求的URL地址，可以带参数或不带参数。URL地址由开发者自定义。请求的参数可以在extraData中指定。
//       "http://192.168.24.131:8000/api/DeviceBedroom?deviceType=1" ,
//       {
//         method: http.RequestMethod.GET, // 可选，默认为http.RequestMethod.GET，用于从服务器获取数据，而POST方法用于向服务器上传数据。
//         // 开发者根据自身业务需要添加header字段。
//         header: {
//           'Content-Type': 'application/json'
//         },
//         expectDataType: http.HttpDataType.STRING, // 可选，指定返回数据的类型。
//       }
//     )
//
//     console.log(responseData.result.toString())
//     const jsonData:DeviceType = JSON.parse(responseData.result.toString())
//     //赋值
//     this.devices=jsonData.data
//   }
//
//   aboutToAppear(): void {
//     this.getBedroom()
//   }
//   build() {
//     NavDestination() {
//       Column({ space: 16 }) {
//         // 顶部标题
//         Text('卧室设备控制')
//           .fontSize(26)
//           .fontWeight(FontWeight.Bold)
//           .margin({ top: 20 })
//
//         // 输入添加区域
//         Row({ space: 10 }) {
//           TextInput({ placeholder: '请输入设备名称', text: this.newDeviceName })
//             .width('70%')
//             .onChange(v => this.newDeviceName = v)
//             .backgroundColor('#ffffff')
//             .borderRadius(8)
//             .padding(8)
//           Button('添加')
//             .backgroundColor('#007DFF')
//             .fontColor('#ffffff')
//             .borderRadius(8)
//             .onClick(() => this.addDevice())
//         }
//         .padding({ left: 16, right: 16 })
//
//         // 设备列表
//         List() {
//           ForEach(this.devices, (device:deviceType) => {
//             ListItem() {
//               Row({ space:10 }) {
//                 //图片
//                 Image(device.deviceIcon)
//                   .width(40)
//                   .height(40)
//                 Text(device.deviceName)
//                   .fontSize(20)
//                   .width('40%')
//                 //滑块  开关
//                 Toggle({ type: ToggleType.Switch, isOn: device.deviceStatus })
//                   .onChange(() => this.toggleDevice(device.deviceId))
//                   .width(60)
//                   .height(30)
//                 Button('删除')
//                   .backgroundColor('#FF4D4F')
//                   .fontColor('#fff')
//                   .borderRadius(8)
//                   .onClick(() => this.deleteDevice(device.deviceId))
//               }
//               .padding(10)
//               .borderRadius(12)
//             }
//             .height(80)
//           }, (device:deviceType) => device.deviceId.toString())
//         }
//         .height('65%')
//         .margin({ top: 10 })
//
//         // 底部提示
//         Text('长按删除或可随时添加新设备')
//           .fontSize(14)
//           .fontColor('#999999')
//           .margin({ bottom: 20 })
//       }
//       .width('100%')
//       .height('100%')
//       .backgroundColor('#F0F2F5')
//       .padding(16)
//     }
//     .onReady((context: NavDestinationContext) => {
//       this.pathStack = context.pathStack;
//     })
//   }
// }