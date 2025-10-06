import { Title } from '../components/Title';
import { Content } from '../interfaces/Common';
import { ImmersiveMode, LevelMode } from '@kit.ArkUI';

@Builder
export function RouterAndNavigationBuilder(name: string, param: Content){
	RouterAndNavigationPage({name, param});
}


@Component
export struct RouterAndNavigationPage {
	@State message: string = 'Hello World';

	pathInfos: NavPathStack = new NavPathStack();

	name: string = '';
	@State param: Content = {
		title: '',
		url: '',
		pageName: '',
		index: ''
	};

	@State @Watch('change') currentIndex: number = 0;
	async change(value: number){
		if(this.currentIndex == 1) {

		} else {
			// this.getUIContext().getPromptAction().closeCustomDialog()
		}
			// this.showDialog = value == 1;
	}

	@State dialogID : number = 0;

	@State barMode : BarMode = BarMode.Fixed;

	@State barPosition : BarPosition = BarPosition.End;

	@State vertical : boolean = false;

	@State isLogin: boolean = true;

	aboutToAppear(): void {
		console.log("aboutToAppear RouterAndNavigationPage")
	}

	@Builder
	plusDialog() {
		Column() {
			Column(){
				Row(){
					Title({title: '发表你的想法'})
					Blank();
					Image($r('sys.media.ohos_ic_public_close'))
						.width(24)
						.height(24)
						.onClick(e => {
						this.getUIContext().getPromptAction().closeCustomDialog(this.dialogID);
					});
				}.alignItems(VerticalAlign.Top)
				.width('100%')
				TextArea({ placeholder: '请输入你的想法，按回车键发表' })
					.minLines(5)
					.enterKeyType(EnterKeyType.Go)
					.margin({top: 20, bottom: 20}).onSubmit(() => {
					this.getUIContext().getPromptAction().closeCustomDialog(this.dialogID);
				});
			}.height('100%')
			.width('100%')
			.backgroundColor('#FFF0F0F0')
			.padding(20)
		}
		.width('100%')
		.height('100%')
		.alignItems(HorizontalAlign.End)
	}

	@Builder
	tabBuilder(title: string, index: number, iconName: string){
		Column() {
			if (index == 2 && this.isLogin) {
				Image($r('app.media.avatar'))
					.size({ width: 25, height: 25})
					.borderRadius(25)
			} else {
			Image(this.currentIndex === index ? $r(`app.media.${iconName}_selected`) : $r(`app.media.${iconName}`))
				.size({ width: index != 1 ? 25 : 45, height: index != 1 ? 25 : 45})
			}
			if(index != 1){
				Text(title)
					.fontColor(this.currentIndex === index ? '#ea9518' : '#6B6B6B')
					.fontWeight(FontWeight.Bold)
					.margin({ top: 5 });
			}
		}
	}

	build() {
		NavDestination() {
			RelativeContainer() {
				Tabs({barPosition: this.barPosition}){
					TabContent(){
						Column(){
							List() {
								ListItem() {
									Row() {
										Column() {
											Title({title: '选择Tabbar 位置', fontSize: 16});
										}.alignItems(HorizontalAlign.Start)
										Blank()
										Row({space: 15}){
											Button("顶部导航").onClick((event: ClickEvent) => {
												this.barPosition = BarPosition.Start;
												this.vertical = false;
											})
											Button("底部导航").onClick((event: ClickEvent) => {
												this.barPosition = BarPosition.End;
												this.vertical = false;
											})
											Button("侧边导航").onClick((event: ClickEvent) => {
												this.barPosition = BarPosition.Start;
												this.vertical = true;
											})
										}
											.margin({ right: 15 })
									}
									.borderRadius(15)
									.shadow({ radius: 100, color: '#ededed' })
									.width('90%')
									.alignItems(VerticalAlign.Center)
									.padding({ left: 15, top: 15, bottom: 15 })
									.backgroundColor(Color.White)
								}
								.width('100%')
								.padding({ top: 20 })
								ListItem() {
									Row() {
										Column() {
											Title({title: '模拟头像显示', fontSize: 16});
										}.alignItems(HorizontalAlign.Start)
										Blank()
										Row({space: 15}){
											Button("登录成功").onClick((event: ClickEvent) => {
												this.isLogin = true;
											})
											Button("注销").onClick((event: ClickEvent) => {
												this.isLogin = false;;
											})
										}
										.margin({ right: 15 })
									}
									.borderRadius(15)
									.shadow({ radius: 100, color: '#ededed' })
									.width('90%')
									.alignItems(VerticalAlign.Center)
									.padding({ left: 15, top: 15, bottom: 15 })
									.backgroundColor(Color.White)
								}
								.width('100%')
								.padding({ top: 20 })
							}
						}.justifyContent(FlexAlign.Start)
						.alignItems(HorizontalAlign.Start)
						.height('100%')

					}.tabBar(this.tabBuilder('首页', 0, 'home'))
					TabContent().tabBar(this.tabBuilder('tab2', 1, 'plus'))
					TabContent(){
						Title({title: '我的'})
					}.tabBar(this.tabBuilder('我的', 2, 'my'))
				}.barMode(this.barMode)
				.divider({strokeWidth: 0.5, color: '#e1e1e1'})
				.vertical(this.vertical)
				.onContentWillChange((currentIndex, nextIndex) => {
					if (nextIndex == 1) {
						this.getUIContext().getPromptAction().openCustomDialog({
							builder: () => this.plusDialog(),
							levelMode: LevelMode.EMBEDDED,
							immersiveMode: ImmersiveMode.EXTEND,
							width: '100%',
							height: '40%',
							alignment: DialogAlignment.Bottom,
							autoCancel: false,
							offset: {dx: 0, dy: 50}
						}).then(dialogId => this.dialogID = dialogId);
						return false
					}
					return true;
				})
				.onChange((index) => {
					this.currentIndex = index;
				});

			}
			.height('100%')
			.width('100%')
		}.title(`${this.param.title}`)
		.onReady((ctx: NavDestinationContext) => {
			// NavDestinationContext获取当前所在的导航控制器
			this.pathInfos = ctx.pathStack;
		})
	}
}
