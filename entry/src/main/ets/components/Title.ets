@Component
export struct Title {
	@Prop title: string;
	@Prop fontSize: number = 16;
	@Prop fontColor: ResourceColor = Color.Black;

	build() {
		Text(this.title).fontSize(this.fontSize).fontWeight(FontWeight.Bold);
	}
}
