export function formatMsToStr(totalMs: number): string {
  // 自定义进制：1秒 = 100毫秒，1分钟 = 60秒
  const MS_PER_SEC = 100;
  const SEC_PER_MIN = 60;
  const MS_PER_MIN = SEC_PER_MIN * MS_PER_SEC;

  const min = Math.floor(totalMs / MS_PER_MIN);
  const remainMs = totalMs % MS_PER_MIN;
  const sec = remainMs / MS_PER_SEC;

  const parts: string[] = [];
  if (min > 0) parts.push(`${min}m`);
  if (sec > 0) parts.push(`${sec}s`);

  return parts.join("");
}
