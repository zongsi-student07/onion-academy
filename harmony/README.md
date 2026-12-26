# 洋葱学园（OnionAcademy）· 原始 HarmonyOS 工程

这是网页版对应的原始 HarmonyOS / ArkTS 原型源码。

## 基本信息

- 应用名：洋葱学园
- 英文名：Onion Academy
- 包名：`com.onion.academy`
- 目标 API：12
- 架构：Stage 模式
- 模块：`entry`（手机）

## 页面

- `pages/HomePage.ets`：首页 + 底部四个 Tab 的容器
- `pages/CourseList.ets`：课程列表 + 学科筛选条
- `pages/CourseDetail.ets`：课程详情（章节 / 详情）
- `pages/VideoPlayer.ets`：视频播放页
- `pages/ExercisePage.ets`：章节练习
- `pages/ProfilePage.ets`：我的
- `components/CourseCard.ets`、`components/SubjectGrid.ets`：可复用组件

## 数据

`entry/src/main/ets/utils/Constants.ets` 里的 `MockData` 保存了：

- 6 个学科：数学、语文、英语、物理、化学、生物
- 6 门课程（两门数学，其余语文、英语、物理、化学）
- 一份共用章节列表
- 4 道带解析的选择题
- 一组用户学习统计

## 当前状态与限制

- 这是一份原型源码，未在当前环境中编译过。
- `entry/src/main/resources/base/media/` 目录是空的，代码里引用的 `app_icon`、`icon` 等图片资源缺失，直接在 DevEco Studio 里编译前需要补齐。
- 部分交互（筛选、搜索、设置入口、视频控制）在原型里是占位处理。
- 已移除 `oh_modules`、`local.properties`、构建缓存等与源码无关的内容。

## 打开方式

1. 用 DevEco Studio 打开 `harmony/` 目录。
2. 确认 SDK / API 12 已配置，按提示安装 ohpm 依赖。
3. 补齐 `AppScope/resources/base/media/` 和 `entry/src/main/resources/base/media/` 中缺少的图标资源。
4. 选择手机模拟器或真机运行，入口页面是 `pages/HomePage`。

网页预览版在仓库根目录，见 [`../index.html`](../index.html)。
