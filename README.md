# BlueCherry

[中文](#中文) · [English](#english)

## 中文

BlueCherry 是一套 Emacs 主题，提供亮色 `bluecherry` 和暗色 `bluecherry-dark`。语法配色的灵感来自 [Cherry Studio](https://github.com/CherryHQ/cherry-studio) 默认主题的代码块；界面和插件样式基于 Emacs 内置的 [Modus Themes](https://protesilaos.com/emacs/modus-themes/) 修改。

### 配色

| 角色 | 亮色 | 暗色 |
| --- | --- | --- |
| 编辑器背景 | 蓝灰 `#e5eaf0` | 深灰 `#303030` |
| 正文、变量和数字 | `#191919` | `#e8e8e8` |
| 关键字 | 紫 `#6c28da` | 紫 `#c4b4fd` |
| 函数 | 蓝 `#2056d1` | 蓝 `#8fc2fb` |
| 类型 | 青 `#0e6983` | 青 `#66e6f7` |
| 字符串 | 绿 `#006e50` | 绿 `#70e9b9` |
| 常量与 C++ 中归为常量的限定名 | 橙 `#9c4705` | 橙 `#febb73` |
| 注释、括号和转义 | 灰 `#606060` | 灰 `#a1a1a1` |

Python 的文档字符串跟注释同色；普通三引号字符串仍是绿色。

### 安装

需要 Emacs 30.1 或更新版本以及 Git。在 Emacs 中用 `M-:` 执行一次：

```elisp
(package-vc-install
 '(bluecherry-theme :url "https://github.com/Brucewahaha/BlueCherry.git"))
```

包激活时会自动登记两个主题，不需要修改 `custom-theme-load-path`。安装后用 `M-x load-theme` 选择 `bluecherry`（亮色）或 `bluecherry-dark`（暗色）。如果希望启动时加载暗色版，在包初始化之后调用 `(load-theme 'bluecherry-dark)`。

如果要开发主题，可改为从现有 Git 工作副本安装：

```elisp
(package-vc-install-from-checkout "/path/to/BlueCherry" "bluecherry-theme")
```

把示例路径换成实际路径，并保留工作副本：包目录会链接到它。

## English

BlueCherry is an Emacs theme with light (`bluecherry`) and dark (`bluecherry-dark`) variants. Its syntax colors are inspired by the code blocks in [Cherry Studio](https://github.com/CherryHQ/cherry-studio)'s default theme. Its interface and package faces are adapted from Emacs's built-in [Modus Themes](https://protesilaos.com/emacs/modus-themes/).

### Palette

| Role | Light | Dark |
| --- | --- | --- |
| Editor background | Blue-gray `#e5eaf0` | Dark gray `#303030` |
| Text, variables, and numbers | `#191919` | `#e8e8e8` |
| Keywords | Purple `#6c28da` | Purple `#c4b4fd` |
| Functions | Blue `#2056d1` | Blue `#8fc2fb` |
| Types | Cyan `#0e6983` | Cyan `#66e6f7` |
| Strings | Green `#006e50` | Green `#70e9b9` |
| Constants and C++ qualifiers highlighted as constants | Orange `#9c4705` | Orange `#febb73` |
| Comments, brackets, and escapes | Gray `#606060` | Gray `#a1a1a1` |

Python docstrings use the comment color. Ordinary triple-quoted strings stay green.

### Installation

Requires Emacs 30.1 or later and Git. Evaluate this once with `M-:`:

```elisp
(package-vc-install
 '(bluecherry-theme :url "https://github.com/Brucewahaha/BlueCherry.git"))
```

Package activation registers both themes automatically. No changes to `custom-theme-load-path` are needed. Run `M-x load-theme` and select `bluecherry` (light) or `bluecherry-dark` (dark). To load the dark theme at startup, call `(load-theme 'bluecherry-dark)` after package initialization.

If you are developing the themes, install from your existing Git checkout instead:

```elisp
(package-vc-install-from-checkout "/path/to/BlueCherry" "bluecherry-theme")
```

Replace the example path with your checkout's path and keep the checkout in place: the package directory links to it.
