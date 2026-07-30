// 单个单词结构
export interface WordItem {
  word: string
  phonetic: string
  sentence: string
  options: string[]
}

export interface Result{
  post_text?:string   // 文案
  right_count:number   // 答对数
  answered_count: number   // 题目总数
  time_used:number  // 耗时
  accuracy: number  // 正确率
}
