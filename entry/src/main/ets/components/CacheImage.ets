import { ImageKnifeComponent, CacheStrategy } from "@ohos/imageknifepro";
import Logger from "../utils/Logger";

@Component
export default struct CacheImage{
	@Prop src: string = '';
	@Prop objectFit: ImageFit = ImageFit.Auto;

	@StorageProp('openImageCache') openImageCache : boolean = true;

	aboutToAppear(): void {
		Logger.info('CacheImage', JSON.stringify(this.openImageCache));
	}

	build(){
		ImageKnifeComponent({
			imageKnifeOption: {
				loadSrc: this.src,
				placeholderSrc: $r("app.media.loading"),
				errorSrc: $r("app.media.load_failed"),
				objectFit: this.objectFit,
				placeholderObjectFit: ImageFit.Contain,
				writeCacheStrategy: this.openImageCache ? CacheStrategy.DEFAULT : CacheStrategy.NONE
			}
		})
	}
}
