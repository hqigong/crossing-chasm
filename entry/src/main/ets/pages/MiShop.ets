import { ImageKnifeComponent } from "@ohos/imageknifepro";
import CacheImage from "../components/CacheImage";
import { MiShop } from "../interfaces/Mishop";
import SwiperDataSource from "../viewmodels/SwiperDataSource";

@Builder
export function MiShopPageBuilder(name: string, params: string){
	MiShopPage({name, params});
}


@Entry
@Component
export struct MiShopPage{
	goodsList: MiShop.goods[] = [{
		thumb: 'https://cdn.cnbj1.fds.api.mi-img.com/nr-pub/202412271920_af1224cd062f4bacd234e18221c00e5e.jpg?thumb=1&q=90&w=344&h=280',
		name: 'Redmi 14C',
		brief: '【持久续航】5160mAh 大电池',
		price: 469,
		priceSuffix:'起'
	},{
		thumb: 'https://cdn.cnbj1.fds.api.mi-img.com/nr-pub/202409251249_996f73fd4cf3af0a9c19df842173794c.jpg?thumb=1&q=90&w=344&h=280',
		name: 'Redmi Note 14 Pro',
		brief: '天玑 7300-Ultra',
		price: 1499,
		priceSuffix:'起'
	},{
		thumb: 'https://cdn.cnbj1.fds.api.mi-img.com/nr-pub/202409251250_8cf433418eeb8671786e148052b07f04.jpg?thumb=1&q=90&w=344&h=280',
		name: 'Redmi Note 14 5G',
		brief: '天玑 7025-Ultra',
		price: 1199,
		priceSuffix:'起'
	},{
		thumb: 'https://cdn.cnbj1.fds.api.mi-img.com/nr-pub/202412311359_6fb45d368530b4f7474e8c221c17315a.jpg?thumb=1&q=90&w=344&h=280',
		name: 'REDMI Turbo 4',
		brief: 'REDMI Turbo 4 好看又能打',
		price: 1999,
		priceSuffix:'起'
	}];
	menus: MiShop.menu[] = [{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/b1749080cf5bbc4dfebff83013bbebaf.png?f=webp&w=216&h=228&bg=FFFFFF',
		name: '米金商城'
	},{
		icon: 'https://i8.mifile.cn/v1/a1/eb5024fe-dfe3-6e53-3e18-675bef5fa06e.webp?w=216&h=228&bg=EAF6FD',
		name: '小米众筹'
	},{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/69c250436545049ccab81c3e32033cf2.png?f=webp&w=216&h=228&bg=FFFFFF',
		name: '手机'
	},{
		icon: 'https://i8.mifile.cn/v1/a1/e8bc849a-0a3b-21a0-6810-7da3a3903dee.webp?w=216&h=228&bg=FDEFDE',
		name: '以旧换新'
	},{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/0434594382110f3bd15c90f040d5d542.jpg?f=webp&w=216&h=228&bg=FFFFFF',
		name: '小米上新'
	},{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/64f3988b6216e4c1ab62a7f50df3e816.png?f=webp&w=216&h=228&bg=FFFFFF',
		name: '智能'
	},{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/9ea68dee2bfa0e55a82236b0d968e975.png?w=216&h=228&bg=FCEAEA',
		name: '笔记本热卖'
	},{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/96c780016ea196743905dc93f9249c39.png?w=216&h=228&bg=FDF5E5',
		name: '电视热卖'
	},{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/9425031cdd7af22d9a23a5ae16d1f57c.jpg?f=webp&w=216&h=228&bg=FFFFFF',
		name: '洗衣机热卖'
	},{
		icon: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/f11f9df6b0b0b428f8c8fc3267131830.png?w=216&h=228&bg=FDEDE8',
		name: '米粉卡'
	}];
	data: SwiperDataSource = new SwiperDataSource([
		'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/705a4436ce7eaebcbb316e0df8c9ec94.jpg?f=webp&w=1080&h=540&bg=FBFBFB',
		'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/9b75ed27949aabab751a5832e501ec10.jpg?f=webp&w=1080&h=540&bg=FEFEFE',
		'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/a1240e83160445d17e96fe29197fe7ce.jpg?f=webp&w=1080&h=540&bg=60918',
		'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/ed78fb7af4d9a7ff0cd8ff1099de5ce1.jpg?f=webp&w=1080&h=540&bg=6070C',
		'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/b8c3976c70fa2a118d5bcb723511e8b6.jpg?f=webp&w=1080&h=540&bg=0',
		'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/d7a88f1c138f2cd1c50d8889db560db8.jpg?f=webp&w=1080&h=540&bg=EBEBEB',
		'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/35d2d1a3f2173b90071b5bad0f23b09e.jpg?f=webp&w=1080&h=540&bg=0'
	]);
	swiperController: SwiperController | undefined;
	navStack: NavPathStack = new NavPathStack();

	@State name : string = '';

	@State params: string = '';

	build() {
		NavDestination(){
			Scroll(){
				Column(){
					this.buildAppDownload();
					this.buildHeader();
					this.buildTabs();
					this.buildSwipe();
					this.buildMenuList();
					this.buildGoodsList();
					Row(){
						Text('更多小米手机产品').fontColor('rgba(0,0,0,0.6)')
							.fontSize(16)
					}.alignItems(VerticalAlign.Center)
					.height(54)
					.justifyContent(FlexAlign.Center)
				}
			}
		}.title('小米商城')
		.onReady((ctx: NavDestinationContext) => {
			this.navStack = ctx.pathStack;
		})
	}

	@Builder
	buildAppDownload() {
		CacheImage({
			src: 'https://cdn.cnbj1.fds.api.mi-img.com/mi-mall/5ec1969d61d40c38f6fb3500d6642d61.png',
			objectFit: ImageFit.Fill
		}).width('100%')
			.height(75)
	}

	@Builder
	buildHeader() {
		Row(){
			Column(){
				CacheImage({src: 'https://m.mi.com/static/img/icon-header-logo3.ddf2a1c313.png'})
					.width(28)
					.height(28)
			}.padding({left: 10, right: 10})
			Column(){
				TextInput({placeholder: '搜索商品名称'}).height(34).width('100%')
			}.flexBasis(1)
			.flexGrow(1)
			Column(){
				Image($r('app.media.my')).width(30).height(30);
			}.padding({left: 10, right: 10})
		}.width('100%')
  }

  @Builder
  buildTabs() {
		Tabs(){
			TabContent(){

			}.tabBar({
				text: '推荐',
			})
			TabContent(){

			}.tabBar({
				text: '智能'
			})
			TabContent(){

			}.tabBar({
				text: '电视'
			})
			TabContent(){

			}.tabBar({
				text: '家电'
			})
			TabContent(){

			}.tabBar({
				text: '笔记本'
			})
		}.height(32)
  }

  @Builder
  buildSwipe() {
		Swiper(this.swiperController) {
			LazyForEach(this.data, (item: string) => {
				CacheImage({src: item,objectFit: ImageFit.Fill})
					.width('100%')
					.height(255)
			}, (item: string) => item)
		}
		.cachedCount(2)
		.index(1)
		.autoPlay(true)
		.interval(4000)
		.loop(true)
		.indicatorInteractive(true)
		.duration(500)
		.itemSpace(0)
		.prevMargin(0)
		.nextMargin(0)
		.indicator( // 设置圆点导航点样式
			new DotIndicator()
				.itemWidth(8)
				.itemHeight(8)
				.selectedItemWidth(8)
				.selectedItemHeight(8)
				.color(0x3c3c3c)
				.selectedColor(Color.White))
		.displayArrow(false)
		.curve(Curve.Linear)
		.onChange((index: number) => {
			console.info(index.toString());
		})
		.onScrollStateChanged((event: ScrollState) => {
			console.info("event: " + event);
		})
		.onGestureSwipe((index: number, extraInfo: SwiperAnimationEvent) => {
			console.info("index: " + index);
			console.info("current offset: " + extraInfo.currentOffset);
		})
		.onAnimationStart((index: number, targetIndex: number, extraInfo: SwiperAnimationEvent) => {
			console.info("index: " + index);
			console.info("targetIndex: " + targetIndex);
			console.info("current offset: " + extraInfo.currentOffset);
			console.info("target offset: " + extraInfo.targetOffset);
			console.info("velocity: " + extraInfo.velocity);
		})
		.onAnimationEnd((index: number, extraInfo: SwiperAnimationEvent) => {
			console.info("index: " + index);
			console.info("current offset: " + extraInfo.currentOffset);
		})
  }

	@Builder
	buildMenuList() {
		Grid(){
			ForEach(this.menus, (item: MiShop.menu) => {
					GridItem() {
						Column(){
							CacheImage({src: item.icon}).width(78).height(78)
						}
					}
			}, (item: MiShop.menu) => item.icon)
		}.columnsTemplate('1fr 1fr 1fr 1fr 1fr')
		.rowsTemplate('1fr 1fr')
		.columnsGap(10)
		.rowsGap(10)
		.width('100%')
		.height(164)
  }

  @Builder
  buildGoodsList() {
		Grid(){
			ForEach(this.goodsList, (item: MiShop.goods) => {
				GridItem() {
					Column(){
						CacheImage({src: item.thumb,objectFit: ImageFit.Contain})
							.width('100%')
							.height(151)
						Text(item.name)
							.fontSize(16)
							.lineHeight(24)
							.fontColor('rgba(0,0,0,0.87)')
							.width('100%')
							.textAlign(TextAlign.Center)
						Text(item.brief)
							.fontSize(12)
							.lineHeight(15)
							.fontColor('rgba(0,0,0,0.54)')
							.width('100%')
							.textAlign(TextAlign.Center)
						Row() {
							Text('￥')
								.fontSize(12)
								.fontColor('#ea625b')
								.textAlign(TextAlign.Center)
							Text(item.price.toString())
								.fontSize(12)
								.fontColor('#ea625b')
								.textAlign(TextAlign.Center)
							Text(item.priceSuffix)
								.fontSize(10)
								.fontColor('#ea625b')
								.textAlign(TextAlign.Center)
						}.height(20)
						.alignItems(VerticalAlign.Center)
						Button('立即购买')
							.backgroundColor('#ea625b')
							.fontColor(Color.White)
							.fontSize(13)
							.borderRadius(0)
							.width(108)
							.height(32)
					}
				}.height(265)
			}, (item: MiShop.goods) => item.thumb)
		}.columnsTemplate('1fr 1fr')
		.rowsTemplate('1fr 1fr')
		.columnsGap(10)
		.rowsGap(10)
		.width('100%')
		.height(530)
  }
}
