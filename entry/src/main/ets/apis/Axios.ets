import axios, { AxiosResponse, AxiosError, InternalAxiosRequestConfig } from '@ohos/axios'
import { promptAction, router } from '@kit.ArkUI';

import Logger from '../utils/Logger';

// 使用库提供的默认配置创建实例
// 此时超时配置的默认值是 `0`
const instance = axios.create();
const TAG = 'AxiosUtil';

// 重写库的超时默认值
// 现在，所有使用此实例的请求都将等待2.5秒，然后才会超时
instance.defaults.timeout = 2500;

// instance.defaults.validateStatus = (status) => {
//   return status >= 200 && status <= 500;
// }

// 添加请求拦截器
instance.interceptors.request.use((config:InternalAxiosRequestConfig) => {
	if (config.headers['Authorization']) return config;
  Logger.info(TAG, 'request url config: ' + JSON.stringify(config));
  return config;
}, (error:AxiosError) => {
  // 对请求错误做些什么
  return Promise.reject(error);
});



// 添加响应拦截器
instance.interceptors.response.use((response:AxiosResponse)=> {
  Logger.info(TAG, 'response: ' + JSON.stringify(response));
  // 对响应数据做点什么


	if (response.status === 200) {
		return response.data;
	} else {
		Logger.error(TAG, 'request url response error: ' + JSON.stringify(response.data));
		throw new Error(JSON.stringify(response.data));
	}
}, (error:AxiosError)=> {
	let response : AxiosResponse | undefined = error.response;

  Logger.error(TAG, 'response error: ' + JSON.stringify(error));
  // 对响应错误做点什么
  return Promise.reject(error);
});

export default instance;
