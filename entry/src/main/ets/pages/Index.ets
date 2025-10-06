import { NetworkTip } from '../components/NetworkTip';
import { Content } from '../interfaces/Common';

@Entry
@Component
struct Index {
  @State message: string = '跨越“鸿”沟';

	pageStack: NavPathStack = new NavPathStack();

	private listArray: Content[] = [{
		title: '页面路由与导航',
		pageName: 'RouterAndNavigation',
		url: 'pages/RouterAndNavigationPage',
		index: '2.1.6'
	},{
		title: '网络数据',
		pageName: 'NetworkData',
		url: 'pages/NetworkPage',
		index: '2.1.7'
	},{
		title: 'ArkWeb混合开发',
		pageName: 'ArkWeb',
		url: '',
		index: '2.1.8'
	}];

  build() {
    RelativeContainer() {
			NetworkTip();
			Navigation(this.pageStack){
				Column(){
					Image($r('app.media.h7g')).width(100).height(100).margin({top: 20, bottom: 20})
				}.width('100%')
				.alignItems(HorizontalAlign.Center)
				Text('跨越“鸿”沟：鸿蒙入门学习教程。')
					.fontSize(20)
					.padding({left:20,right:20, bottom: 20})
				List() {
					ForEach(this.listArray, (item: Content) => {
						ListItem() {
							Row() {
								Column() {
									Text(item.index + ' ' + item.title)
										.fontSize(16)
										.margin({ bottom: 5 })
								}
								.alignItems(HorizontalAlign.Start)

								Blank()

								Row()
									.width(12)
									.height(12)
									.margin({ right: 15 })
									.border({
										width: { top: 2, right: 2 },
										color: 0xcccccc
									})
									.rotate({ angle: 45 })
							}
							.borderRadius(15)
							.shadow({ radius: 100, color: '#ededed' })
							.width('90%')
							.alignItems(VerticalAlign.Center)
							.padding({ left: 15, top: 15, bottom: 15 })
							.backgroundColor(Color.White)
						}
						.width('100%')
						.padding({top: 20})
						.onClick(() => {
							// this.getUIContext().getRouter().pushUrl({url: 'pages/RouterAndNavigationPage'});
							this.pageStack.pushPathByName(item.pageName, item); // 将name指定的NaviDestination页面信息入栈,传递的参数为param
						})
					}, (item: Content): string => item.pageName)
				}
				.listDirection(Axis.Vertical)
				.edgeEffect(EdgeEffect.Spring)
				.sticky(StickyStyle.Header)
				.chainAnimation(false)
				.width('100%')
				.height('100%')
			}.mode(NavigationMode.Stack)
			.hideToolBar(true)
			.hideTitleBar(true)
			.ignoreLayoutSafeArea([],[LayoutSafeAreaEdge.TOP])
			.width('100%')
			.height('100%')
			// .backgroundColor(Color.Red)
			.title(this.message)
    }
    .height('100%')
    .width('100%')
  }
}
