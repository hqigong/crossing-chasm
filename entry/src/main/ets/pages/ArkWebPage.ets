import ListItemContainer from "../components/ListItemContainer";
import { Content } from '../interfaces/Common';


@Builder
export function ArkWebPageBuilder(name: string, param: Content){
  ArkWebPage({name, param});
}

@Entry
@Component
export struct ArkWebPage {

  @State name: string = '';

  @State pathInfos : NavPathStack = new NavPathStack();

  @State param: Content = {
    title: '',
    url: '',
    pageName: '',
    index: ''
  };

  @Styles
  listItemStyle(){
    .width('100%')
    .padding({ top: 20 })
  }

  build() {
    NavDestination() {
      List() {
        ListItem() {
          ListItemContainer({ title: '加载在线网页（常用）' }) {
            Row({ space: 15 }) {
              Button('打开项目地址').onClick((event: ClickEvent) => {
                let map: Record<string, string> = {
                  "url": 'https://github.com/hqigong/crossing-chasm'
                };
                this.pathInfos.pushPathByName('WebView', map)
              })
            }
          }
        }.listItemStyle();
        ListItem() {
          ListItemContainer({ title: '加载本地网页' }) {
            Row({ space: 15 }) {
              Button('打开本地网页').onClick((event: ClickEvent) => {
                let map: Record<string, string | Resource > = {
                  "url": $rawfile('webgl_animation_keyframes.html')
                };
                this.pathInfos.pushPathByName('WebView', map)
              })
            }
          }
        }.listItemStyle();
        ListItem(){
          ListItemContainer({ title: '加载html片段' }) {
            Row({ space: 15 }) {
              Button('打开项目地址').onClick((event: ClickEvent) => {
                let map : Record<string, string> = {
                  "url" : 'https://github.com/hqigong/crossing-chasm'
                };
                this.pathInfos.pushPathByName('WebView', map)
              })
            }
          }
        }.listItemStyle();
      }
    }.title(`${this.param.title}`)
    .onReady((ctx: NavDestinationContext) => {
      // NavDestinationContext获取当前所在的导航控制器
      this.pathInfos = ctx.pathStack;
    })
  }
}