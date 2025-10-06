import { webview } from "@kit.ArkWeb";
import { CodePreviewParams } from "../interfaces/Common";
import Logger from "../utils/Logger";


@Builder
export function CodePreviewPageBuilder(name: string, params: CodePreviewParams){
	CodePreviewPage({name, title: params.title, code: params.code});
}


@Entry
@Component
struct CodePreviewPage{
	controller: webview.WebviewController = new webview.WebviewController();

	@State code: string = '';

	@State title: string = '';

	@State name: string = '';

	@State pathInfos : NavPathStack = new NavPathStack();

	build() {
		NavDestination(){
			Column(){
				Web({ src: `data:text/html, <html style="height: 100%"><head><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.6.0/styles/github-dark.min.css"><script src="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.6.0/highlight.min.js"></script><style>html,body{margin: 0;padding: 0;}html,body,pre,code{width:100%;height: 100%;box-sizing: border-box;}</style></head><body style="height: 100%">
				<pre style="height:100%"><code class="language-typescript hljs">${this.code}</code></pre><script>hljs.highlightAll();</script></body></html>`, controller: this.controller })
					.fileAccess(true)
					.javaScriptAccess(true)
					.domStorageAccess(true)
					.height('100%')
			}.height('100%')
		}.title(`代码预览-${this.title}`).onReady((ctx: NavDestinationContext) => {
			this.pathInfos = ctx.pathStack;
		})
	}
}
