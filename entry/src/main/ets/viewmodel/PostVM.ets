import { AxiosResponse } from '@ohos/axios'
import { AxiosUtil } from 'ets/utils/AxiosUtils';
import { Result } from "ets/model/Vacab_Interface";
export interface SubmitData {
  post_text: string
  right_count:number
  answered_count:number
  time_used:number
}

export interface GetAllData {
  id:number
  post_text: string
  right_count:number
  answered_count:number
  like_count:number
  time_used:number
  nickname:string
}

export interface OperateZanData {
  post_id: number
  liked:boolean
}

export interface Response<T> {
  code: number
  message: string
  data: T
}


// 提交答题信息：打卡
export async function SubmitAnswer(data:Result): Promise<Response<SubmitData>> {
  const testAxios = AxiosUtil.instance
  console.log(JSON.stringify(data))
  const req: SubmitData = { post_text:data.post_text || '路漫漫其修远兮，吾将上下而求索。', right_count:data.right_count, answered_count:data.answered_count, time_used:data.time_used }
  const res: AxiosResponse<Response<SubmitData>> = await testAxios.post("/post/create", req)
  return res.data
}



// 获取打卡信息：获取所有
export async function GetAll(): Promise<Response<GetAllData[]>> {
  const testAxios = AxiosUtil.instance
  const res: AxiosResponse<Response<GetAllData[]>> = await testAxios.get("/post/getAll")
  return res.data
}

// 创建点赞
export async function IsZan(data:number): Promise<Response<OperateZanData>> {
  const testAxios = AxiosUtil.instance
  console.log(JSON.stringify(data))
  const req: OperateZanData = { post_id: data, liked:true}
  const res: AxiosResponse<Response<OperateZanData>> = await testAxios.post("/like/status", req)
  return res.data
}


// 创建点赞
export async function OperateZan(data:number): Promise<Response<OperateZanData>> {
  const testAxios = AxiosUtil.instance
  console.log(JSON.stringify(data))
  const req: OperateZanData = { post_id: data, liked:false}
  const res: AxiosResponse<Response<OperateZanData>> = await testAxios.post("/like/toggle", req)
  return res.data
}

