import { OperateZanData, Response, OperateZan} from "ets/viewmodel/PostVM"

export function msToSecond(ms: number): number {
  const sec = ms / 100
  return Number(sec.toFixed(1))
}

export function getAccuracy(total: number, rightNum: number): number {
  if (total <= 0) return 0;
  const rate = (rightNum / total) * 100;
  return Number(rate.toFixed(0));
}

export function getRank(total: number, rightNum: number, timeCost: number): string {
  if (total <= 0) return 'C';
  const accuracy = (rightNum / total) * 100;

  // 基准：20题答对15题、耗时60s评为S
  const baseTimePerQuestion = 360 / 1; // 3秒/题
  const sTimeLimit = total * baseTimePerQuestion;

  if (accuracy >= 60 && timeCost <= sTimeLimit) {
    return 'S';
  } else if (accuracy >= 50) {
    return 'A';
  } else if (accuracy >= 40) {
    return 'B';
  } else {
    return 'C';
  }
}

export function getRankColor(rank: string): ResourceColor {
  switch(rank) {
    case 'S': return '#ffd460'
    case 'A': return '#ffd3b6'
    case 'B': return '#62d2a2'
    case 'C': return '#d3d4d8'
    default: return '#d3d4d8'
  }
}

export async function extractZanStatus(id:number) {
  const source = await OperateZan(id)
  const extract = source.data.liked
  return !!extract
}

