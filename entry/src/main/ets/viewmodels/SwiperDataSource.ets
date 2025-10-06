export default class SwiperDataSource implements IDataSource {
	private list: string[] = [];

	constructor(list: string[]) {
		this.list = list;
	}

	totalCount(): number {
		return this.list.length;
	}

	getData(index: number): string {
		return this.list[index];
	}

	registerDataChangeListener(listener: DataChangeListener): void {
	}

	unregisterDataChangeListener() {
	}
}
