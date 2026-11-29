<p align="center">
  <img src="docs/icon/panely-icon-stacked.svg" width="160" alt="Panely">
</p>

<h1 align="center">Panely</h1>

<p align="center">
  一款面向 macOS 的极简、快速漫画与图片查看器。<br>
  <em>A minimal, fast comic &amp; image viewer for macOS.</em>
</p>

<p align="center">
  <a href="README.md">English</a> · <a href="README.ko.md">한국어</a> · <strong>简体中文</strong>
</p>

<p align="center">
  📖 <a href="docs/manual.md">用户手册（英文）</a> · <a href="docs/manual.ko.md">사용 설명서（한국어）</a>
</p>

<p align="center">
  <img alt="platform" src="https://img.shields.io/badge/platform-macOS%2014%2B-blue">
  <img alt="swift" src="https://img.shields.io/badge/swift-5-orange">
  <img alt="license" src="https://img.shields.io/badge/license-Apache%202.0-green">
  <a href="https://github.com/sejoung/Panely/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/sejoung/Panely/actions/workflows/ci.yml/badge.svg"></a>
  <a href="https://github.com/sejoung/Panely/actions/workflows/release.yml"><img alt="Release" src="https://github.com/sejoung/Panely/actions/workflows/release.yml/badge.svg"></a>
  <a href="https://github.com/sejoung/Panely/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/sejoung/Panely?label=latest&color=brightgreen"></a>
  <a href="https://github.com/sponsors/sejoung"><img alt="Sponsor" src="https://img.shields.io/badge/sponsor-%E2%9D%A4-ea4aaa?logo=githubsponsors&logoColor=white"></a>
</p>

---

## 下载与代码仓库

请前往[下载页面](https://sejoung.github.io/Panely/)选择 macOS 或 Windows
版本。两个平台分别维护代码仓库和发布版本。

| 平台 | 源代码 | 下载 |
| --- | --- | --- |
| macOS | [sejoung/Panely](https://github.com/sejoung/Panely) | [最新 macOS 版本](https://github.com/sejoung/Panely/releases/latest) |
| Windows | [sejoung/PanelyWindows](https://github.com/sejoung/PanelyWindows) | [最新 Windows 版本](https://github.com/sejoung/PanelyWindows/releases/latest) |

本文档和本仓库针对 **macOS**。Windows 的系统要求、安装方式和已知限制请参阅
[Windows 用户手册](https://github.com/sejoung/PanelyWindows/blob/main/docs/manual.md)。

## 概览

Panely 是一款不打扰阅读的漫画阅读器：不需要时自动隐藏界面，侧边栏可以
收起，查看区域始终尽可能大。应用固定使用深色模式，减少明亮界面对阅读的
干扰。

查看器核心基于 AppKit（`NSScrollView` 和图层支持的图片视图），即使面对大尺寸
页面，缩放、滚动和重新居中也保持原生般流畅。

## 功能

### 阅读体验

- 单页、双页跨页和纵向滚动（Webtoon）三种布局，可通过工具栏直接选择，快捷键为
  `⌘⇧1` / `⌘⇧2` / `⌘⇧3`。
- 双页模式支持“单独显示封面”：第 1 页单独显示，之后按 `(2,3)`、`(4,5)`…
  配对，避免封面导致跨页错位；设置会持久化，默认关闭。
- 支持从左到右和从右到左阅读；纵向模式固定为从上到下。
- 三种适配模式：适合屏幕、适合宽度、适合高度，对应 `⌘1` / `⌘2` / `⌘3`。
  手动缩放或平移后，适配选择会自动取消高亮；再次点击即可恢复适配。
- 缩放快捷键：`⌘+`、`⌘-`、`⌘0`。按住 `⌘` 滚动可围绕光标连续缩放，触控板
  捏合和双击 1×/2× 也可使用。
- `⌘L` 锁定当前视图大小，在窗口、侧边栏尺寸变化或布局切换时保持缩放比例。
- 窗口变化时自动重新适配（未锁定且未手动缩放时），手动缩放默认会保留。
- 同一系列的卷册之间保留手动缩放；切换到其他系列时使用新书的适配值。
- 自动居中、分页模式预加载前后各两页（双页模式为前后两组）。
- 连续阅读：到达卷末时显示下一卷卡片；在第 0 页明确向前翻页时显示上一卷卡片。
- 处理大型来源时显示“打开 / 解压 / 加载 / 构建纵向页面”等阶段进度。
- `⌘R` 重新加载当前书籍。源文件或正在阅读的文件夹发生变化时显示“重新加载 /
  忽略”提示，而不会悄悄改变阅读位置。
- 无法读取的页面显示错误占位，不会破坏整个跨页或纵向页面。
- 分页布局中，普通滚轮或触控板滚动在页面无法继续平移时翻页；可在 View 菜单中
  开关此行为，设置会持久化。

### 文件支持

- 打开文件夹、`CBZ/ZIP`、`CBR/RAR`（包括 RAR 4、RAR 5 和 solid 压缩包）。格式按
  文件内容识别，因此扩展名修改不会影响打开。
- 选择包含多个卷册的文件夹时自动识别系列根目录并打开第一卷。
- 支持最多 3 层嵌套压缩包，累计解压大小上限为 5 GB，以降低 zip bomb 风险。
- 嵌套压缩包使用基于内容的持久缓存，位于
  `~/Library/Caches/panely-extraction-cache/`，LRU 上限为 10 GB。
- 可导出诊断报告，包含应用和 macOS 版本、最近日志、脱敏后的打开/加载事件、
  缓存大小、当前设置和最近一次阅读器错误。
- 文件名采用自然排序（`1, 2, 10` 而不是 `1, 10, 2`），并过滤隐藏项和非图片文件。

### 导航与资料库

- 键盘优先：`←` / `→` / `Space` 翻页，`[` / `]` 切换卷册，`⌘O` 打开，`⌘R`
  重新加载，`⌘G` 跳转页面，`⌘D` 添加页面书签，`⌘⇧D` 添加或移除收藏。
- 资料库侧边栏默认固定，可用 `⌃⌘S` 切换为自动隐藏；鼠标移到左边缘即可呼出，
  `ESC` 立即收起。
- 工具栏和底部滑块支持自动隐藏或用 `⌃⌘T` 固定。
- 文件夹与压缩包使用不同图标，并显示 `.cbz` / `.zip` / `.cbr` / `.rar` 后缀。
- 打开书籍后自动展开其父文件夹；资料库内容变化时通过 FSEvents 自动刷新，也可
  点击侧边栏刷新按钮手动刷新。
- 侧边栏显示阅读进度、已完成状态、“继续阅读”、收藏和跨书籍页面书签。
- `⌃⌘P` 打开右侧缩略图栏，点击缩略图即可跳转；缩略图按需加载。
- “最近打开”在多次启动之间保留，应用启动时可自动恢复上次的资料库文件夹。
- 从 Finder 单独打开书籍时，可授权其所在文件夹，以便访问同目录的上一卷和下一卷。
- 界面语言支持系统默认、English 和 한국어；应用会根据系统语言回退到英语。

### 翻译辅助（实验功能，macOS 26 及以上）

Panely 可以在设备本地识别漫画气泡文字，并将机器翻译叠加显示在页面上。该功能
默认关闭，请在“设置 → 实验性功能”中开启。原图始终保留，数据不会离开 Mac。

- 日文使用 manga-ocr int8（包括竖排文字），中文、英文和韩文使用 PP-OCRv5 mobile；
  翻译模型为 Google Gemma 4 E2B，通过 llama.cpp 在 GPU 上运行。
- OCR 和翻译模型只需下载一次，总大小约 3.51 GB；安装前会校验固定的 SHA-256。
- 每页最多同时处理 16 个气泡，并保留前文上下文，让人名、语气和称呼保持连贯。
- 支持多语言任务、逐页重译、漏检文字补读、气泡编辑、隐藏气泡和撤销编辑。
- 翻译可在后台继续，任务窗口（`⌥⌘J`）显示进度、暂停、继续和停止操作。
- 可以将译文导出为 CBZ、ZIP 或图片文件夹，不会修改原始书籍。
- 支持按系列批量翻译，并针对 Webtoon 纵向页面处理跨图片切片的气泡。
- 译文按页面和语言缓存到 `~/Library/Caches/panely-translation-cache/`，缓存可在设置中清理。

### 状态保存

- 每本书独立保存阅读位置，即使嵌套压缩包重新解压或外置磁盘挂载路径变化也能恢复。
- 布局、阅读方向和适配模式按系列保存；侧边栏、工具栏和视图锁定是全局设置。
- 书签和收藏使用安全作用域书签，符合 macOS 沙盒要求；存储有数量上限，避免
  `UserDefaults` 数据过大。

## 系统要求

- macOS 14（Sonoma）或更高版本
- 翻译辅助需要 macOS 26 或更高版本
- 从源代码构建需要 Xcode 26.4 或更高版本
- 翻译辅助推荐 Apple Silicon Mac；翻译时模型约占用 3.5 GB 内存并使用 GPU

## 安装发布版本

从[发布页面](https://github.com/sejoung/Panely/releases/latest)下载最新的
`Panely-x.y.z.zip` 并解压。

Panely 是开源软件，但没有 Apple 公证（项目没有付费 Developer ID），首次启动时
Gatekeeper 可能提示无法验证应用。请按以下步骤允许启动：

1. 将 `Panely.app` 拖入 `/Applications`。
2. 右键（或按住 Control 点击）`Panely.app`，选择“打开”。
3. 如果仍被阻止，请打开“系统设置 → 隐私与安全性”，在安全性区域点击 Panely
   旁边的“仍要打开”。

也可以在移动到 `/Applications` 后执行：

```bash
xattr -dr com.apple.quarantine /Applications/Panely.app
```

## 从源代码构建

```bash
git clone https://github.com/sejoung/Panely.git
cd Panely
open Panely.xcodeproj
```

选择 **Panely** scheme 后按 `⌘R`。

也可以使用脚本安装本地 Release 或 Debug 版本：

```bash
scripts/install-local.sh            # Release → /Applications/Panely.app
scripts/install-local.sh --debug    # Debug → Panely Debug.app
scripts/install-local.sh --help
```

本项目使用 Swift Package Manager，主要依赖包括：

- [ONNX Runtime](https://github.com/microsoft/onnxruntime-swift-package-manager)：运行 OCR 模型
- [ZIPFoundation](https://github.com/weichsel/ZIPFoundation)：读取和解压 ZIP/CBZ
- [swift-log](https://github.com/apple/swift-log)：日志门面
- [UnrarKit](https://github.com/abbeycode/UnrarKit)：读取和解压 RAR/CBR
- [llama.cpp](https://github.com/ggml-org/llama.cpp)：在 GPU 上运行翻译模型

Xcode 首次构建时会自动解析依赖。翻译模型和 OCR 模型不随应用发布包提供，需从
翻译面板或设置中下载。

## Finder 集成

Panely 注册为文件夹、`.cbz`、`.zip`、`.cbr` 和 `.rar` 的打开方式。

- 文件：右键 →“打开方式”→ **Panely**
- 文件夹：将文件夹拖到 Panely.app 或 Dock 图标上，或在菜单栏使用“文件 → 打开”

如果 Finder 的“打开方式”中出现多个旧版本，可使用 `mdfind` 找出旧副本，清理后
重建 LaunchServices 数据库。将 Release 版本放在 `/Applications` 通常最稳定。

## 快捷键与手势

| 输入 | 操作 |
|:--|:--|
| `⌘O` | 打开文件夹 / CBZ / ZIP / CBR / RAR |
| `⌘R` | 重新加载当前书籍 |
| `←` / `→` | 上一页 / 下一页（遵循阅读方向） |
| `Space` | 下一页 |
| `[` / `]` | 上一卷 / 下一卷 |
| `⌘G` | 跳转到页面 |
| `⌘D` | 添加或移除页面书签 |
| `⌘⇧D` | 添加或移除当前书籍收藏 |
| `⌘⇧1` / `⌘⇧2` / `⌘⇧3` | 单页 / 双页 / 纵向布局 |
| `⌘1` / `⌘2` / `⌘3` | 适合屏幕 / 宽度 / 高度 |
| `⌘+` / `⌘-` / `⌘0` | 放大 / 缩小 / 重置缩放 |
| `⌘L` | 锁定或解锁视图大小 |
| `⌃⌘S` | 固定或取消固定侧边栏 |
| `⌃⌘T` | 固定或取消固定工具栏 |
| `⌃⌘P` | 显示或隐藏缩略图栏 |
| `⇧⌘T` | 在原文和译文之间切换 |
| `⌥⌘T` | 翻译当前书籍 / 暂停 |
| `⇧⌘E` | 开启或关闭气泡编辑模式 |
| `⌥⌘J` | 打开后台任务窗口 |
| 双击图片 | 在 1× 和 2× 缩放之间切换 |
| 滚轮 / 触控板 | 页面无法继续平移时翻页 |
| 触控板捏合 | 放大或缩小 |
| 拖动顶部 28 px 区域 | 移动窗口 |

## 测试

```bash
scripts/test.sh                         # 快速测试层（CI 使用）
scripts/test.sh --only TranslationControllerTests --repeat 5
scripts/test.sh --skip-build --only DebouncerTests
scripts/check-release.sh                # Release 构建与架构/签名检查
scripts/test-slow.sh                    # 额外运行慢速测试
scripts/test-visual.sh                  # 视觉回归测试
scripts/test-model.sh [--model PATH]    # 真实翻译模型测试
scripts/test-ocr.sh SWIFT_OPTIMIZATION_LEVEL=-O
scripts/benchmark-translation.sh [--book PATH]
```

测试结果默认保存到 `build/test-results/`。视觉测试和真实模型测试是可选的，详见
各脚本的 `--help`。

## 项目结构

```text
Panely/
├── PanelyApp.swift              # 应用入口与窗口/菜单
├── Core/                         # 漫画来源、归档、图片、日志和系统服务
├── Features/Reader/              # 阅读器、缩放、布局、导航和缩略图
├── Features/Library/             # 资料库、收藏、书签、最近打开和阅读进度
├── Features/Translation/         # OCR、翻译、编辑、导出和后台任务
├── Features/Settings/            # 常规、资料库、存储、诊断和实验设置
├── PanelyTests/                  # 与源代码对应的测试、快照和基准测试
├── docs/                         # 用户手册、截图、发布说明和图标
├── scripts/                      # 构建、测试、截图、安装和发布脚本
└── Packages/                    # 本地 vendored 依赖（UnrarKit、llama.cpp）
```

## 架构说明

- `ReaderViewModel` 使用 `@Observable` 和 `@MainActor`，将加载、导航、图像、书签、
  阅读进度和翻译拆分到职责单一的协作者中。
- 归档读取器以 actor 封装 ZIPFoundation 与 UnrarKit；solid RAR 会先解压到缓存，
  避免每次读取都从头解压。
- 查看器采用 SwiftUI 外壳与 AppKit 滚动核心，使用 `NSScrollView`、自定义居中裁剪视图
  和可回收图片视图来支持大尺寸页面与长 Webtoon。
- 纵向布局会预取页面尺寸，使用占位图和可见范围窗口按需加载，避免一次性解码整本书。
- 图片、缩略图、翻译和嵌套归档均有独立缓存，并在内存压力下自动回收。
- 所有生产服务都通过 `AppDependencies` 注入，测试可以替换文件系统、书签、日志、
  翻译和设置服务，不触碰真实用户数据。

## 发布

推送匹配 `v*` 的标签后，GitHub Actions 会自动构建并发布。发布前请先创建
`docs/releases/vX.Y.Z.md`，然后使用：

```bash
scripts/release.sh patch   # 1.0.0 → 1.0.1
scripts/release.sh minor   # 1.0.1 → 1.1.0
scripts/release.sh major   # 1.1.0 → 2.0.0
scripts/release.sh 1.2.3   # 指定版本
```

CI 在推送到 `main` 或创建 PR 时运行快速测试；慢速测试、视觉回归和真实模型测试
需要通过专用脚本显式启用。发布包是一个 zip，翻译模型由应用在首次使用时下载。

## 重新生成应用图标

修改 `docs/icon/panely-icon-stacked.svg` 后执行：

```bash
scripts/generate-app-icon.sh
```

脚本会生成 `Panely/AppIcon.icns`。需要通过 Homebrew 安装 `librsvg` 和 `imagemagick`。

## 参与贡献

欢迎提交贡献，请遵循以下原则：

- 保持无干扰、极简的界面设计。
- 遵循 macOS 约定，使用 SF Symbols、原生菜单和键盘优先交互。
- 遵守沙盒限制，不访问用户未授权的路径。
- 非平凡的纯函数应在 `PanelyTests/` 中配套测试。

请在 [github.com/sejoung/Panely](https://github.com/sejoung/Panely) 提交 Issue 或 PR。

## 许可证

Apache License 2.0，详见 [LICENSE](LICENSE)。
