@Entry
@Component
// 032201218 陈彦哲
struct Login {
  @State username: string = '';
  @State password: string = '';
  @State isChecked: boolean = false;

  build() {
    Column() {
      Column({ space: 8 }) {
        Text('欢迎回来')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .alignSelf(ItemAlign.Start)
        Text('传一农业物联网系统')
          .fontSize(20)
          .fontColor(Color.Gray)
          .alignSelf(ItemAlign.Start)
      }
      .width('100%')
      .height('30%')
      .alignItems(HorizontalAlign.Start)
      .justifyContent(FlexAlign.Center)
      .padding({ left: 30 })

      Column({ space: 20 }) {
        // 账号输入框
        Stack({ alignContent: Alignment.Start }) {
          TextInput({ placeholder: '请输入账号' })
            .backgroundColor(Color.Transparent)  // 透明
            .height(48)
            .borderRadius(8)
            .fontSize(16)
            .width('100%')
            // 增加左侧内边距（40vp）来给图标留位置
            .padding({ left: 40 })
            .onChange((value) => {
              this.username = value;
            })

          // 图标组件，它会被叠在输入框上面
          Image($r('app.media.account'))
            .width(20)
            .height(20)
            .fillColor(Color.Gray)
            .opacity(0.6)
            .alignSelf(ItemAlign.Center) // 垂直居中
            .margin({ left: 10 }) // 调整位置，让它离左边缘有一定距离
        }
        .backgroundColor(Color.White)  // 设置Stack背景色为白色
        .borderRadius(8)               // 设置Stack圆角
        .shadow({                      // 添加阴影
          radius: 8,
          color: '#1a000000',          // 黑色，透明度10%左右（1a是10%的黑色）
          offsetX: 0,
          offsetY: 2
        })
        .height(48) //
        .width('100%')

        // 密码输入框
        Stack({ alignContent: Alignment.Start }) {
          // 1. 输入框组件
          TextInput({ placeholder: '请输入密码' })
            .type(InputType.Password)
            .backgroundColor(Color.Transparent)  // 透明
            .height(48)
            .borderRadius(8)
            .fontSize(16)
            .width('100%')
            // 增加左侧内边距来给图标留位置
            .padding({ left: 40 })
            .onChange((value) => {
              this.password = value;
            })

          // 2. 图标组件
          Image($r('app.media.secret'))
            .width(20)
            .height(20)
            .fillColor(Color.Gray)
            .opacity(0.6)
            .alignSelf(ItemAlign.Center) // 垂直居中
            .margin({ left: 10 }) // 调整位置
        }
        .backgroundColor(Color.White)  // 设置Stack背景色为白色
        .borderRadius(8)               // 设置Stack圆角
        .shadow({                      // 添加阴影
          radius: 8,
          color: '#1a000000',          // 黑色，透明度10%左右（1a是10%的黑色）
          offsetX: 0,
          offsetY: 2
        })
        .height(48) // 保证和输入框高度一致
        .width('100%')

        // 登录按钮
        Button('登录')
          .width('100%')
          .height(50)
          .fontSize(18)
          .backgroundColor("#1cbf6e")
          .margin({ top: 10 })
          .onClick(() => {
            if (this.username === '' || this.password === '') {
              console.log('登录失败：账号和密码不能为空！');
            } else if (!this.isChecked) {
              console.log('登录失败：请先同意用户协议！');
            } else {
              console.log('登录成功！');
              console.log(`账号: ${this.username}, 密码: ${this.password}`);
            }
          })
      }
      .width('85%')
      .height('40%')

      //footer - 底部区域，放用户协议和版权信息
      Column() {
        // 复选框和用户协议文本，用Row横向排列
        Row({ space: 5 }) {
          Checkbox()
            .select(this.isChecked)
            .onChange((checked) => {
              this.isChecked = checked;
            })
            .width(12)
            .height(12)
          Text() {
            Span('已阅读并同意')
              .fontSize(12)
              .fontColor(Color.Gray) // 其他文字保持灰色
            Span('《服务协议》') // 只需要这个是链接
              .fontSize(12)
              .fontColor("#2769e3") // 设置为蓝色
              .onClick(() => {
                this.getUIContext().getRouter().pushUrl({ url: 'pages/AgreementPage' });
                console.log('点击了用户协议链接！');
              })
            Span('和')
              .fontSize(12)
              .fontColor(Color.Gray) // 其他文字保持灰色
            Span('《隐私政策》') // 只需要这个是链接
              .fontSize(12)
              .fontColor("#2769e3") // 设置为蓝色
              .onClick(() => {
                this.getUIContext().getRouter().pushUrl({ url: 'pages/AgreementPage' });
                console.log('点击了用户协议链接！');
              })
          }
        }
        .margin({ bottom: 20 });
      }
      .width('100%')
      .height('30%')
      .justifyContent(FlexAlign.End)
    }
    .width('100%')
    .height('100%')
    .linearGradient({
      angle: 180,
      colors: [
        ['#ddfefd', 0],      // 左上
        ['#e1fee0', 0.5],    // 中间顶部
        ['rgba(221,254,253,0.3)', 0.7],  // 中间偏下
        ['rgba(225,254,224,0)', 1]       // 底部完全透明
      ]
    })
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
  }
}