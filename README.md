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

已在 Emacs 30.1 上验证，无需额外安装主题包。把仓库放到 `user-emacs-directory` 下的 `site-lisp/BlueCherry/`，作为手动安装的第三方主题。默认路径下可以这样克隆：

```sh
mkdir -p ~/.emacs.d/site-lisp
git clone https://github.com/Brucewahaha/BlueCherry.git ~/.emacs.d/site-lisp/BlueCherry
```

不用 Git 也可以：[下载 ZIP](https://github.com/Brucewahaha/BlueCherry/archive/refs/heads/main.zip)，把解压出来的目录放到 `site-lisp/`，并改名为 `BlueCherry`。

在 Emacs 配置中添加下面一行。主题使用 `custom-theme-load-path`，只加到 `load-path` 不够：

```elisp
(add-to-list 'custom-theme-load-path
             (expand-file-name "site-lisp/BlueCherry/" user-emacs-directory))
```

重启 Emacs，或用 `M-x eval-region` 执行这一行，再用 `M-x load-theme` 选择 `bluecherry`（亮色）或 `bluecherry-dark`（暗色）。如果希望启动时自动加载，在配置中接着写 `(load-theme 'bluecherry-dark)`。

也可以把三个 `bluecherry-*.el` 文件一起复制到 `user-emacs-directory`（通常是 `~/.emacs.d/`），直接用 `M-x load-theme`，不必添加搜索路径。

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

Tested on Emacs 30.1. No additional theme packages are needed. Install the theme under `site-lisp/BlueCherry/` in `user-emacs-directory`. For the default directory:

```sh
mkdir -p ~/.emacs.d/site-lisp
git clone https://github.com/Brucewahaha/BlueCherry.git ~/.emacs.d/site-lisp/BlueCherry
```

Without Git, [download the ZIP](https://github.com/Brucewahaha/BlueCherry/archive/refs/heads/main.zip), move the extracted directory into `site-lisp/`, and rename it to `BlueCherry`.

Add the following to your Emacs init file. Themes are discovered through `custom-theme-load-path`; adding the directory to `load-path` alone is not enough:

```elisp
(add-to-list 'custom-theme-load-path
             (expand-file-name "site-lisp/BlueCherry/" user-emacs-directory))
```

Restart Emacs, or evaluate that line with `M-x eval-region`. Then use `M-x load-theme` and select `bluecherry` (light) or `bluecherry-dark` (dark). To load the dark theme at startup, add `(load-theme 'bluecherry-dark)` after the path setup.

Alternatively, copy all three `bluecherry-*.el` files into `user-emacs-directory` (usually `~/.emacs.d/`) and use `M-x load-theme` without adding a search path.
