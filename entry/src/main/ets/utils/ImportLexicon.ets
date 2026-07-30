import common from '@ohos.app.ability.common';
import { util } from '@kit.ArkTS';
import { WordItem } from '../model/Vacab_Interface';
import { showLexicon } from './preferences';

export class LexiconUtil{
  // 异步加载 rawfile 中的 JSON 文件
  static async loadCityData(context:common.UIAbilityContext): Promise<WordItem[]> {

    let Lexicon:WordItem[] = []
    try {
      console.log('最终222', showLexicon())
      // 1. 通过 resourceManager 获取 rawfile 文件内容，返回 Uint8Array
      let SelectLexiconIndex = '1'

      if (showLexicon() !== ''){
        SelectLexiconIndex = showLexicon()
      }

      const rawFileData: Uint8Array = await context.resourceManager.getRawFileContent(`libraries${SelectLexiconIndex}.json`);

      // 2. 使用 TextDecoder 将字节数组解码为字符串
      const decoder: util.TextDecoder = util.TextDecoder.create('utf-8');
      const jsonString: string = decoder.decodeToString(rawFileData);

      // 3. 将 JSON 字符串解析为数据对象
      const parsed: Object | null = JSON.parse(jsonString);
      if (parsed !== null) {
        Lexicon = parsed as WordItem[];
      }
    } catch (error) {
      const err = error as BusinessError;
      console.error(`加载 rawfile 失败, code: ${err.code}, message: ${err.message}`);
    }
    return Lexicon;
  }

  static RandomOrder(arr: WordItem[]): WordItem[] {
    // 浅拷贝，不污染原数组
    const list = [...arr];
    let i = list.length;
    while (i > 1) {
      i--;
      const randIdx = Math.floor(Math.random() * (i + 1));
      // 交换元素
      let GeneratedDestructArray_1 = [list[randIdx], list[i]];
      list[i] = GeneratedDestructArray_1[0];
      list[randIdx] = GeneratedDestructArray_1[1];
    }
    return list;
  }
}