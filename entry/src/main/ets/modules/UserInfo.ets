export  interface userType{
  avatar: string;
  username:string,
  password:string,
  confirmPassword:string,
  email:string,
  phoneNumber:string
}

export  interface jsonType{
  code:number,
  message:string,
  data:userType,
  success:boolean
}

export  interface DeviceType{
  code: string;
  message:string,
  data:[],
  success:boolean
}
export interface DialogButton {
  text: string;
  color: string;
}

// 2. 定义弹窗配置接口
export interface DialogOptions {
  title: string;
  message: string;
  buttons: DialogButton[];
}

// 3. 定义弹窗返回结果接口
export interface DialogResult {
  index: number;
}