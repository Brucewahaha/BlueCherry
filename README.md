# BlueCherry

[中文](#中文) · [English](#english)

## 中文

BlueCherry 是一套 Emacs 主题，提供亮色 `bluecherry` 和暗色 `bluecherry-dark`。语法配色的灵感来自 [Cherry Studio](https://github.com/CherryHQ/cherry-studio) 默认主题的代码块；界面和插件样式基于 Emacs 内置的 [Modus Themes](https://protesilaos.com/emacs/modus-themes/) 修改。

### 配色

| 角色 | 亮色 | 暗色 |
| --- | --- | --- |
| 编辑器背景 | 蓝灰 `#e5eaf0` | 深灰 `#303030` |
| 正文、变量和数字 | `#191919` | `#e8e8e8` |
| 光标 | `#191919` | 橙 `#febb73` |
| 当前行背景 | 浅灰 `#dbe0e5` | 灰 `#464647` |
| Visual / 鼠标选区背景 | 浅蓝 `#becfef` | 深蓝 `#0034b8` |
| 多编辑（Iedit）匹配项背景 | 薄荷绿 `#a7d8b8` | 青绿 `#3b5c53` |
| 匹配括号背景 / 前景 | 琥珀 `#efba65` / `#191919` | 浅青 `#94e8f4` / `#18282e` |
| 关键字 | 紫 `#6c28da` | 紫 `#c4b4fd` |
| 函数 | 蓝 `#2461e9` | 蓝 `#8fc2fb` |
| 类型 | 青 `#107490` | 青 `#66e6f7` |
| 字符串 | 绿 `#008020` | 绿 `#70e9b9` |
| 常量与 C++ 中归为常量的限定名 | 青 `#107490` | 浅蓝 `#66e6f7` |
| 标点和括号 | 正文色 `#191919` | 正文色 `#e8e8e8` |
| 注释和转义 | 灰 `#737373` | 灰 `#a1a1a1` |
| 标签与选择器 | 玫红 `#c0143d` | 玫红 `#fda4af` |
| 链接 | 蓝 `#2461e9` | 蓝 `#61a7fc` |
| Diff 新增前景 | 绿 `#117e3b` | 绿 `#48de81` |
| Diff 删除前景 | 红 `#dd2829` | 红 `#fa7b7b` |

亮色基础色值由 Cherry 原始 OKLCH 值转换为 8 位 sRGB，字符串另改用更鲜的绿色 `#008020`。颜色类别采用本主题的自定义映射，背景和选区保留自定义值。

BlueCherry 直接定义核心 Font Lock 配色，界面和插件样式继续使用 Modus。函数定义与调用同色，变量和成员属性的定义与引用都使用正文色。

Python 的文档字符串跟注释同色；普通三引号字符串使用字符串色。转义字符单独着色需语言模式提供相应 face。

### 安装

需要 Emacs 30.1 或更新版本以及 Git。在 Emacs 中用 `M-:` 执行一次：

```elisp
(package-vc-install
 '(bluecherry-theme :url "https://github.com/Brucewahaha/BlueCherry.git"))
```

包激活时会自动登记两个主题，不需要修改 `custom-theme-load-path`。安装后用 `M-x load-theme` 选择 `bluecherry`（亮色）或 `bluecherry-dark`（暗色）。如果希望启动时加载暗色版，在包初始化之后调用 `(load-theme 'bluecherry-dark)`。

## English

BlueCherry is an Emacs theme with light (`bluecherry`) and dark (`bluecherry-dark`) variants. Its syntax colors are inspired by the code blocks in [Cherry Studio](https://github.com/CherryHQ/cherry-studio)'s default theme. Its interface and package faces are adapted from Emacs's built-in [Modus Themes](https://protesilaos.com/emacs/modus-themes/).

### Palette

| Role | Light | Dark |
| --- | --- | --- |
| Editor background | Blue-gray `#e5eaf0` | Dark gray `#303030` |
| Text, variables, and numbers | `#191919` | `#e8e8e8` |
| Cursor | `#191919` | Orange `#febb73` |
| Current line background | Light gray `#dbe0e5` | Gray `#464647` |
| Visual / mouse selection background | Light blue `#becfef` | Deep blue `#0034b8` |
| Iedit occurrence background | Mint green `#a7d8b8` | Teal `#3b5c53` |
| Matching bracket background / foreground | Amber `#efba65` / `#191919` | Light cyan `#94e8f4` / `#18282e` |
| Keywords | Purple `#6c28da` | Purple `#c4b4fd` |
| Functions | Blue `#2461e9` | Blue `#8fc2fb` |
| Types | Cyan `#107490` | Cyan `#66e6f7` |
| Strings | Green `#008020` | Green `#70e9b9` |
| Constants and C++ qualifiers highlighted as constants | Cyan `#107490` | Light blue `#66e6f7` |
| Punctuation and brackets | Text color `#191919` | Text color `#e8e8e8` |
| Comments and escapes | Gray `#737373` | Gray `#a1a1a1` |
| Tags and selectors | Rose `#c0143d` | Rose `#fda4af` |
| Links | Blue `#2461e9` | Blue `#61a7fc` |
| Added Diff foreground | Green `#117e3b` | Green `#48de81` |
| Removed Diff foreground | Red `#dd2829` | Red `#fa7b7b` |

Light base colors are converted from Cherry's original OKLCH values to 8-bit sRGB, with strings adjusted to a more vivid green (`#008020`). This theme uses custom category mappings, backgrounds, and selection colors.

BlueCherry sets core Font Lock colors directly and uses Modus for interface and package styling. Function calls match definitions; variables and properties use the text color for both declarations and references.

Python docstrings use the comment color. Ordinary triple-quoted strings use the string color. Separate escape coloring requires the language mode to provide the appropriate face.

### Installation

Requires Emacs 30.1 or later and Git. Evaluate this once with `M-:`:

```elisp
(package-vc-install
 '(bluecherry-theme :url "https://github.com/Brucewahaha/BlueCherry.git"))
```

Package activation registers both themes automatically. No changes to `custom-theme-load-path` are needed. Run `M-x load-theme` and select `bluecherry` (light) or `bluecherry-dark` (dark). To load the dark theme at startup, call `(load-theme 'bluecherry-dark)` after package initialization.
