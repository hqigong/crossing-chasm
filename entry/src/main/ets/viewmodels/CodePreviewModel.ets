interface Args {
	title: string;
	code: string;
}

interface Headers {
	Accept: string;
	"Accept-Encoding": string;
	Connection: string;
	Host: string;
	Remoteip: string;
	"User-Agent": string;
	"X-Real-Ip-2": string;
	"X-Real-Ip-Ai": string;
}

export class  CodePreviewModel {
	protected args: Args = {
		title: '',
		code: ''
	};

	protected headers: Headers = {
		Accept: "",
		"Accept-Encoding": "",
		Connection: "",
		Host: "",
		Remoteip: "",
		"User-Agent": "",
		"X-Real-Ip-2": "",
		"X-Real-Ip-Ai": ""
	};

	protected origin: string = '';
	protected url: string = '';

	public getArgs(){
		return this.args;
	}

	public getHeaders(){
		return this.headers;
	}

	public getOrigin(){
		return this.origin;
	}

	public getUrl(){
		return this.url;
	}

	toString(): string {
		return `CodePreviewModel(args=${JSON.stringify(this.args)};headers=${JSON.stringify(this.headers)}; origin=${this.origin}; url=${this.url})"`;
	}
}

