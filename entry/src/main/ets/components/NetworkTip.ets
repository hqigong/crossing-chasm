@Component
export struct NetworkTip {
	@StorageProp('netAvailable') netAvailable : boolean = true;

	build() {
		if (!this.netAvailable)
		Column(){
			Text('当前网络不可用')
		}
		.width('100%')
		.height(30)
		.alignItems(HorizontalAlign.Center)
		.justifyContent(FlexAlign.Center)
		.backgroundColor(Color.Orange);
	}
}
