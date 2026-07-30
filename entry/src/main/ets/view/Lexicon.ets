import { LexiconIF } from 'ets/model/Lexicon_interface'
import { saveLexicon, showLexicon } from 'ets/utils/preferences'
import { Prompt } from 'ets/utils/Base';


@Entry
@ComponentV2
struct Lexicon {

  @Local Lexicon:LexiconIF[] = [
    {
      title:'小学英语',
      desc:'面向小学 3-6 年级在校学生，课程侧重基础单词、简单句型与口语启蒙，是搭建英语学习入门认知的基础学科。',
      bg:'#62d2a2'
    },
    {
      title:'初中英语',
      desc:'承接小学英语知识体系，系统学习语法框架、长篇短文与基础写作，夯实完整的初级英语读写听说综合能力。',
      bg:'#a6d0e4'
    },
    {
      title:'高中英语',
      desc:'在初中英语基础上拓展高阶词汇、复杂长难句式与议论文写作，深度训练阅读理解与逻辑表达，对接大学英语学习要求。',
      bg:'#f2c6b4'
    },
    {
      title:'雅思 (IELTS)',
      desc:'托福考试是全球认可度最高的语言考试，被全球160多个国家超过12000所综合性大学、机构和学院认证。',
      bg:'#e6a4b4'
    }
  ]

  build() {


  Column({space:12}){
    Image($r('app.media.cover')).width('100%').height(120).borderRadius(6)

      Text('选择词库等级').width('100%').fontSize(18).textAlign(TextAlign.Start)
      List({space:8}){
        ForEach(this.Lexicon, (item:LexiconIF, index)=>{
          ListItem(){
            Column({space:4}){
              Text(item.title).fontSize(18).fontWeight(FontWeight.Medium).fontColor('#ffffffff')
              Text(item.desc).fontSize(14).fontColor('#ffffffff')
            }.width('100%').height(100).borderRadius(6).backgroundColor(item.bg).padding(16).alignItems(HorizontalAlign.Start)
            .onClick(()=>{
              saveLexicon((index + 1).toString())
              Prompt(this.getUIContext(), `成功切换至${item.title}`)
            })
          }
        })
      }.width('100%').height('100%')
    }.width('100%').height('100%').padding(20)
  }
}

export {Lexicon}