import axios from '../apis/Axios';
import ListItemContainer from '../components/ListItemContainer';
import { Content, CodePreviewParams } from '../interfaces/Common';
import { buffer, util } from '@kit.ArkTS';
import { CodePreview } from '../interfaces/CodePreview';
import { CommonUtil } from '../utils/Common';
import { http } from '@kit.NetworkKit';
import { ImageKnife } from '@ohos/imageknifepro';


@Builder
export function NetworkPageBuilder(name: string, param: Content){
	NetworkPage({name, param});
}

@Entry
@Component
export struct NetworkPage {
	dialogId: number = 0;

	@Styles
	listItemStyle(){
		.width('100%')
		.padding({ top: 20 })
	}

	@StorageLink('openImageCache') openImageCache : boolean = true;

	@State name: string = '';

	@State pathInfos : NavPathStack = new NavPathStack();

	@State param: Content = {
		title: '',
		url: '',
		pageName: '',
		index: ''
	};

	async requestHttpBasicAuth(){
		try{
			let base64 = new util.Base64Helper();
			let result = await axios.get<null, Object>('https://echo.apifox.com/basic-auth/admin/123456', {
				headers: {
					Authorization: `Basic ${base64.encodeToStringSync(new Uint8Array(buffer.from('admin:123456').buffer))}`
				}
			});
			if (result instanceof Object) return this.getUIContext().getPromptAction().showToast({message: '请求成功:' + JSON.stringify(result)});
			this.getUIContext().getPromptAction().showToast({message: "请求失败" + JSON.stringify(result) });
		} catch (e) {
			this.getUIContext().getPromptAction().showToast({message: "请求失败" + JSON.stringify(e) });
		}
	}

	async requestQueryApiWithHttp<T>() : Promise<T>{
		return new Promise((resolve, reject) => {
			let httpRequest = http.createHttp();
			httpRequest.request('https://echo.apifox.com/get', {
				extraData: {
					title: 'requestQueryApi',
					code: '1234'
				},
				expectDataType: http.HttpDataType.OBJECT
			}, (err, data) => {
				if (err) reject(err);
				let result = data.result as T;
				resolve(result);
			});
		});
	}

	async requestQueryApi(){
		try{
			let result = await axios.get<CodePreviewParams, CodePreview>('https://echo.apifox.com/get', {
				params: {code: `1234`, title: 'requestQueryApi'}
			});

			this.getUIContext().getPromptAction().showDialog({
				message: `请求成功: title: ${result.args.title} ; code: ${result.args.code}`
			});
		} catch (e) {
			this.getUIContext().getPromptAction().showToast({message: "请求失败" + JSON.stringify(e) });
		}
	}


	build() {
		NavDestination() {
			List() {
				ListItem() {
					ListItemContainer({title: 'HTTP Basic Auth'}){
						Row({space: 15}){
							Button("查看代码").onClick(async ev => {
								let params: CodePreviewParams = {
									title: 'HTTP Basic Auth',
									code: CommonUtil.escapeHTML(`async requestHttpBasicAuth(){
	try{
		let base64 = new util.Base64Helper();
		let result = await axios.get<null, Object>('https://echo.apifox.com/basic-auth/admin/123456', {
			headers: {
				Authorization: \`Basic $\{base64.encodeToStringSync(new Uint8Array(buffer.from('admin:123456').buffer))}\`
			}
		});
		if (result instanceof Object) return this.getUIContext().getPromptAction().showToast({message: '请求成功:' + JSON.stringify(result)});
		this.getUIContext().getPromptAction().showToast({message: "请求失败" + JSON.stringify(result) });
	} catch (e) {
		this.getUIContext().getPromptAction().showToast({message: "请求失败" + JSON.stringify(e) });
	}
}`)
								};
								this.pathInfos.pushPathByName('CodePreview', params);
							})
							Button("发起请求").onClick(ev => {
								this.requestHttpBasicAuth();
							});
						}
					};
				}.listItemStyle();
				ListItem() {
					ListItemContainer({title: 'JSON数据解析和序列化'}){
						Row({space: 15}){
							Button("查看代码").onClick(async ev => {
								let params: CodePreviewParams = {
									title: 'JSON数据解析和序列化',
									code: CommonUtil.escapeHTML(`async requestQueryApi(){
	try{
		// 请求数据
		let result = await axios.get<CodePreviewParams, CodePreview>('https://echo.apifox.com/get', {
			params: {code: "", title: 'requestQueryApi'}
		});

		this.getUIContext().getPromptAction().showDialog({
			message: \`请求成功: title: $\{result.args.title} ; code: $\{result.args.code}\`
		});
	} catch (e) {
		this.getUIContext().getPromptAction().showToast({message: "请求失败" + JSON.stringify(e) });
	}
}`)
								};
								this.pathInfos.pushPathByName('CodePreview', params);
							})
							Button("发起请求").onClick(async ev => {
								this.requestQueryApi();
							});
						}
					};
					}.listItemStyle();
				ListItem(){
						ListItemContainer({title: '图片加载与缓存策略'}) {
							Row({ space: 15 }) {
								Text(`缓存状态：${this.openImageCache ? '开启' : '关闭'}`)
								Button(this.openImageCache ? '关闭缓存': '开启缓存').onClick((event: ClickEvent) => {
									this.openImageCache = !this.openImageCache;
								});
								Button("查看小米商城").onClick(async ev => {
									if(!this.openImageCache) {
										ImageKnife.getInstance().removeAllMemoryCache();
										ImageKnife.getInstance().removeAllFileCache();
									}
									this.pathInfos.pushPathByName('MiShop', '');
								})
							}
						}
				}.listItemStyle();
			}
			.height('100%')
		}.title(`${this.param.title}`)
		.onReady((ctx: NavDestinationContext) => {
			// NavDestinationContext获取当前所在的导航控制器
			this.pathInfos = ctx.pathStack;
		})
	}
}
