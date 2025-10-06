import { webview } from "@kit.ArkWeb";
import { BusinessError } from '@kit.BasicServicesKit';


@Builder
export function WebViewPageBuilder(name: string, param: Record<string, string>){
  WebViewPage({name, param});
}

@Entry
@Component
export struct WebViewPage {
  @State name: string = '';
  @State pathInfos: NavPathStack = new NavPathStack();
  @State param: Record<string, string | Resource> = {};

  controller: webview.WebviewController = new webview.WebviewController();

  uiContext: UIContext = this.getUIContext();

  // 构造域名和本地文件的映射表
  schemeMap = new Map([
    ["https://threejs.org/examples/models/gltf/LittlestTokyo.glb", "LittlestTokyo.glb"],
    ["https://threejs.org/build/three.module.js", "build/three.module.js"],
  ])
  // 构造本地文件和构造返回的格式mimeType
  mimeTypeMap = new Map([
    ["LittlestTokyo.glb", 'model/gltf-binary'],
    ["build/three.module.js", "application/javascript"]
  ])


  aboutToAppear(): void {
    webview.WebviewController.setWebDebuggingAccess(true, 9222);
  }

  build() {
    NavDestination() {
      Web({src: this.param.url, controller: this.controller})
        .mixedMode(MixedMode.All)
        .fileAccess(true)
        .onTitleReceive((event) => {
          this.name = event.title;
        })
        .onPageEnd((event) => {
          this.name = event.url
        })
        .onControllerAttached(() => {
          try {
            // 设置允许可以跨域访问的路径列表
            this.controller.setPathAllowingUniversalAccess([
              this.uiContext.getHostContext()!.resourceDir,
              this.uiContext.getHostContext()!.filesDir + "/example"
            ])
            this.controller.loadUrl("file://" + this.uiContext.getHostContext()!.resourceDir + "/index.html")
          } catch (error) {
            console.error(`ErrorCode: ${(error as BusinessError).code}, Message: ${(error as BusinessError).message}`);
          }
        })
        .onInterceptRequest((event) => {
          if (!event) {
            return;
          }
          // 此处匹配自己想要加载的本地离线资源，进行资源拦截替换，绕过跨域
          if (this.schemeMap.has(event.request.getRequestUrl())) {
            let rawfileName: string = this.schemeMap.get(event.request.getRequestUrl())!;
            let mimeType = this.mimeTypeMap.get(rawfileName);
            if (typeof mimeType === 'string') {
              let response = new WebResourceResponse();
              // 构造响应数据，如果本地文件在rawfile下，可以通过如下方式设置
              response.setResponseData($rawfile(rawfileName));
              response.setResponseEncoding('utf-8');
              response.setResponseMimeType(mimeType);
              response.setResponseCode(200);
              response.setReasonMessage('OK');
              response.setResponseIsReady(true);
              return response;
            }
          }
          return null;
        })
        .height('100%');
    }.title(`Webview-${this.name}`).onReady((ctx: NavDestinationContext) => {
      this.pathInfos = ctx.pathStack;
    })
  }
}