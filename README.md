# 洋葱学园（OnionAcademy）· Web 预览版

这是从 HarmonyOS（ArkTS）原型 **OnionAcademy** 转换出来的纯静态网页，方便在浏览器里直接预览，也方便继续改版。

**在线预览：** <https://zongsi-student07.github.io/onion-academy/>

## 这个软件是什么

原始工程是一个 HarmonyOS 学习类 App 原型，应用名 **洋葱学园**，包名 `com.onion.academy`，目标 API 12。它包含：

- 首页：搜索框、热门学科、继续学习卡片、推荐课程
- 课程：学科筛选、课程列表
- 章节练习：4 道数学选择题，支持判题、解析、得分和重新练习
- 我的：学习统计、课程进度、设置入口
- 课程详情：章节列表 / 课程详情两个 Tab
- 视频播放：播放进度、收藏、后退 / 快进、上一节 / 下一节

所有数据都是本地 Mock，没有后端、没有真实视频文件、没有登录系统。

## 页面与交互

路由使用 URL Hash，页面文件都在根目录，不需要任何构建步骤：

| 地址 | 对应页面 |
| --- | --- |
| `#/home` | 首页 |
| `#/courses` | 课程列表（可筛选学科） |
| `#/practice` | 章节练习 |
| `#/profile` | 我的 |
| `#/course/1` | 课程详情（数字为课程 id） |
| `#/video/1/0` | 视频播放（课程 id / 章节序号） |

网页版补齐了原型里只写了占位点击的处理：

- 首页搜索会实时过滤课程
- 点击学科会跳到课程页并自动筛选
- 课程筛选可以切换
- 答题选择、提交、解析、下一题、重新练习完整可用
- 视频进度、播放 / 暂停、前后 10 秒、收藏、上下节可交互（时间会真实走动，但没有真实视频画面）
- “复制页面链接”、设置项点击会给出 Toast 提示

## 文件结构

```
.
├── index.html          # 页面骨架
├── styles.css          # 全部样式（配色变量在 :root）
├── app.js              # Hash 路由、页面渲染与交互
├── data.js             # 课程 / 章节 / 题目 / 用户 Mock 数据
├── assets/logo.svg     # 洋葱 Logo 与 favicon
├── harmony/            # 原始 HarmonyOS ArkTS 源码
├── .nojekyll           # 让 GitHub Pages 按静态文件原样发布
└── README.md
```

## 本地预览

任选一种即可：

```bash
# Python
python -m http.server 8080

# 或 Node（需要全局安装 serve）
npx serve .
```

然后打开 <http://localhost:8080>。直接用浏览器打开 `index.html` 也能运行，但用静态服务器更接近线上效果。

## 改版指南

- **改课程、章节、题目、用户信息：** 编辑 `data.js`。课程放在 `courses`，章节放在 `chapters`（按课程 id 对应数组），题目放在 `questions`。
- **改配色：** 编辑 `styles.css` 顶部的 `:root` 变量，比如 `--primary` 是主色橙色，`--secondary` 是蓝色。
- **改布局：** 样式都在 `styles.css` 里，按页面区块分好了注释。
- **改路由或交互：** 编辑 `app.js` 里的 `render()` 和各 `case` 分支。
- **发布：** 把改动 push 到 `main` 分支后，GitHub Pages 会自动重新构建，通常 1 分钟内生效。

## 原始 HarmonyOS 源码

原始工程已经原样保存在 [`harmony/`](harmony/) 目录中，方便对照或继续做原生版本。详见 [`harmony/README.md`](harmony/README.md)。

需要说明的是：本地找到的这份 HarmonyOS 源码是一个未编译的原型，`entry/src/main/resources/base/media/` 下缺少 `icon`、`app_icon` 等图片资源；网页版用 SVG 和 emoji 替代了这些图标。

## 与原始原型的差异

为了在浏览器里可运行、可演示，网页版做了这些适配：

1. 用 Hash 路由替代 ArkUI 页面路由。
2. 原型的筛选、搜索、部分按钮只写了空处理；网页版让它们真实可用。
3. 原型的章节列表所有课程共用一份；网页版按课程补充了各自的章节和适合人群。
4. 补齐了原型中缺失的图标资源（改用 `assets/logo.svg` 和 emoji）。
5. 桌面端会居中显示成手机宽度，移动端全屏显示。

除此之外，页面结构、配色、文案和主要数据都尽量保持与原始 ArkTS 原型一致。

## 技术栈

纯 HTML + CSS + JavaScript，无框架、无依赖、无构建。适合直接改 `data.js` 快速改版，也适合后续替换成 Vue / React 等框架。
