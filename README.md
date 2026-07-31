# VocabFlows（词汇流）

一款基于 ArkTS + ArkUI 开发的鸿蒙英语单词记忆应用，支持词库切换、计时答题、正确率统计、打卡记录与手机号验证码登录。


## 操作预览

<table>
  <tr>
  <td align="center">
      <img src="https://bu.dusays.com/2026/07/31/6a6bfb6bdf8ee.gif" width="160" style="border-radius:16px"><br/>
      <small>启动画面</small>
    </td>
    <td align="center">
      <img src="https://bu.dusays.com/2026/07/31/6a6bfbd30a42a.gif" width="160" style="border-radius:16px"><br/>
      <small>答题打卡</small>
    </td>
    <td align="center">
      <img src="https://bu.dusays.com/2026/07/31/6a6bfbfa1e049.gif" width="160" style="border-radius:16px"><br/>
      <small>登录登出</small>
    </td>
  </tr>
</table>

## 功能特性

- **词库切换**：小学、初中、高中、雅思四级词库自由切换
- **计时答题**：随机抽题、选项乱序、计时作答
- **答题反馈**：答对/答错即时高亮，自动进入下一题
- **成绩统计**：正确率、耗时、答题个数、评级（S/A/B/C）
- **打卡分享**：登录后提交答题记录到服务端
- **个人中心**：我的打卡、检查更新、退出登录

## 技术栈

- **开发语言**：ArkTS
- **UI 框架**：ArkUI（ComponentV2）
- **开发架构**：MVVM架构
- **网络请求**：@ohos/axios
- **状态管理**：@Local / AppStorageV2 / data.preferences
- **开发环境**：DevEco Studio / HarmonyOS SDK


## 项目结构

```
VocabFlows/
├── AppScope/                     # 应用级配置
│   ├── app.json5                 # 应用配置
│   └── resources/                # 应用级资源
├── entry/                        # 入口模块
│   └── src/main/
│       ├── ets/
│       │   ├── entryability/     # Ability 入口
│       │   ├── pages/            # 页面容器
│       │   │   └── Index.ets     # 底部 Tab 容器
│       │   ├── view/             # 业务页面
│       │   │   ├── Home.ets      # 答题主页
│       │   │   ├── Mine.ets      # 我的页面
│       │   │   ├── Circles.ets   # 圈子页面
│       │   │   ├── Lexicon.ets   # 词库选择页
│       │   │   ├── MyRecord.ets  # 我的打卡页
│       │   │   └── Login.ets     # 手机号登录页
│       │   ├── commons/          # 公共组件
│       │   │   └── FinishAnser.ets  # 答题结果弹窗
│       │   ├── utils/            # 工具类
│       │   │   ├── AxiosConfig.ets   # Axios 配置
│       │   │   ├── AxiosUtils.ets    # Axios 封装
│       │   │   ├── auth.ets          # 登录相关接口
│       │   │   ├── ImportLexicon.ets # 词库加载
│       │   │   ├── preferences.ets   # 持久化工具
│       │   │   ├── Base.ets          # 提示工具
│       │   │   └── config.ets        # 全局配置
│       │   ├── viewmodel/        # 业务逻辑
│       │   │   ├── CirclesUtil.ets   # 评级与正确率
│       │   │   ├── MineUtil.ets      # 个人中心工具
│       │   │   └── PostVM.ets        # 提交打卡接口
│       │   └── model/            # 数据模型
│       │       ├── Vacab_Interface.ets
│       │       ├── Lexicon_interface.ets
│       │       └── Mine_interface.ets
│       └── resources/            # 模块资源
│           ├── rawfile/          # 词库 JSON
│           └── profile/
│               └── main_pages.json  # 页面路由注册
├── hvigor/                       # 构建配置
├── build-profile.json5           # 构建配置
└── README.md                     # 项目说明
```

## 核心配置

在 `entry/src/main/ets/utils/config.ets` 中配置后端地址：

```typescript
export class AxiosConfig {
  static IP: string = 'http://10.0.2.2:3000/'
}
```

## 页面说明

| 页面 | 文件 | 说明 |
|------|------|------|
| 首页 | `view/Home.ets` | 选择题目数量、开始答题、查看进度与准确率 |
| 圈子 | `view/Circles.ets` | 展示打卡记录列表 |
| 我的 | `view/Mine.ets` | 个人信息、我的打卡、退出登录 |
| 词库 | `view/Lexicon.ets` | 切换小学/初中/高中/雅思词库 |
| 登录 | `view/Login.ets` | 手机号验证码登录 |
| 打卡 | `view/MyRecord.ets` | 个人打卡记录（待实现） |

## 数据流说明

1. 应用启动时 `EntryAbility` 初始化 `preferences`。
2. `Home` 页面加载时从 `rawfile` 读取默认词库 JSON。
3. 用户切换词库后，持久化保存词库索引，`Home` 在 `onPageShow` 中重新加载。
4. 开始答题后打乱题库与选项，答题过程中实时统计正确率与进度。
5. 答题结束弹出结果弹窗，登录用户可提交打卡记录。

## 开发注意事项

1. 首次运行前请确保 `config.ets` 中的后端地址可访问。
2. `module.json5` 中已声明必要权限，如 `ohos.permission.INTERNET`。
3. 所有业务接口统一通过 `AxiosUtil` 发起，避免直接使用 axios 实例。
4. 词库文件放置在 `entry/src/main/resources/rawfile/libraries{1-4}.json`。
