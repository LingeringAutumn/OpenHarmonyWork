@Entry
@Component
struct Welcome {
  @State message: string = '陈彦哲';
  @State count:number = 5

  aboutToAppear(): void {
    console.log("页面加载了")
    let inter = setInterval(()=>{
      console.log('倒计时开始...')
      this.count--;
      if(this.count<=0){
        clearInterval(inter)
        this.getUIContext().getRouter().replaceUrl(
          {url:'pages/Index'}
        )
      }
    },1000)
  }

  build() {
    Column() {
      //head
      Column(){
        Button('跳过'+this.count)
          .height(35)
          .backgroundColor('rgba(0,0,0,0.4)')
          .margin({right:10})
          .onClick(()=>{
            this.getUIContext().getRouter().replaceUrl({
              url:'/index'
            })
          })
      }.width('100%')
      .height('10%')
      // .backgroundColor(Color.Red)
      .alignItems(HorizontalAlign.End)//交叉轴居右
      .padding(10)
      //body
      Column(){
        Image($r('app.media.pic001')).objectFit(ImageFit.Contain)
          .width('80%')
      }.width('100%')
      .height('60%')
      .margin({top:50})
      // .backgroundColor(Color.Green)
      //footer
      Column({space:8}){
        Row() {
          Text('版权信息 @ 2000-2025 ｜')
            .fontColor('#CCC')
            .fontSize(14)
          Text('IPv6')
            .fontColor('#CCC')
            .fontSize(10)
            .border({width:1,style:BorderStyle.Solid,color:'#CCC'})
            .borderRadius(15)
            .padding({left:4,right:4})
        }
        Text('农业物联网系统')
          .fontColor('#CCC')
          .fontSize(14)
      }.width('100%')
      .height('30%')
      // .backgroundColor(Color.Blue)
      .justifyContent(FlexAlign.End)
      .padding({bottom:60})
    }
    .height('100%')
    .width('100%')
    .linearGradient({
      angle:180,
      colors:[
        ['rgba(223,244,229,1)',0],
        ['rgba(223,244,229,1)',0.3],
        ['rgba(223,244,229,0)',1],
      ]
    })
    .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP])
  }
}