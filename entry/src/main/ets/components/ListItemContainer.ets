import { Title } from "./Title";

@Component
export default struct ListItemContainer {

	@State title : string = '';

	@BuilderParam contentBuilder:()=>void = this.emptyBuilder

	@Builder
	emptyBuilder(){

	}

	build() {
		Row() {
			Column() {
				Title({title: this.title});
			}.alignItems(HorizontalAlign.Start)
			Blank()
			this.contentBuilder();
		}
		.borderRadius(15)
		.shadow({ radius: 100, color: '#ededed' })
		.width('90%')
		.alignItems(VerticalAlign.Center)
		.padding(15)
		.backgroundColor(Color.White)
	}
}
