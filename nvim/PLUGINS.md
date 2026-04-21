# Neovim 0.12.1 插件手册

版本由 `lazy-lock.json` 锁定（首次 `:Lazy sync` 后生成）。
当前使用插件数：**23**

---

## 插件管理器

### lazy.nvim
- **仓库**: folke/lazy.nvim（stable 分支）
- **作用**: 插件安装、懒加载、版本锁定

| 命令 | 功能 |
|---|---|
| `:Lazy` | 打开插件管理 UI |
| `:Lazy sync` | 安装 / 更新 / 清理插件 |
| `:Lazy update` | 仅更新 |
| `:Lazy clean` | 删除未使用插件 |
| `:Lazy profile` | 查看启动耗时 |

---

## 主题

### tokyonight.nvim
- **仓库**: folke/tokyonight.nvim
- **当前变体**: `night`
- **切换**: `:colorscheme tokyonight-day / tokyonight-moon / tokyonight-storm`

---

## 标签栏

### bufferline.nvim
- **仓库**: akinsho/bufferline.nvim
- **依赖**: nvim-web-devicons
- **作用**: 将 buffer 显示为 VSCode 风格 tab 栏，带 LSP 诊断图标
- **样式**: slant 分隔符，tokyonight 原生配色
- **neo-tree 偏移**: 打开文件树时自动为 tab 栏留出偏移，不重叠

| 键位 | 功能 |
|---|---|
| `<S-h>` / `<S-l>` | 切换上 / 下一个 buffer |
| `<leader>1`–`9` | 直接跳到第 N 个 buffer tab |
| `<leader>q` | 关闭当前 buffer |

---

## UI 增强

### noice.nvim
- **仓库**: folke/noice.nvim
- **依赖**: nui.nvim · nvim-notify
- **作用**: 全面替换默认 UI，包括：
  - **cmdline** — 屏幕中央浮窗，带图标前缀（`  ` `/` `  ` 等）
  - **hover doc** — treesitter 渲染 markdown，圆角边框，代码块语法高亮
  - **signature help** — 函数签名浮窗美化
  - **消息路由** — 过滤 "written"、搜索计数等噪音消息

| 命令 | 功能 |
|---|---|
| `:Noice` | 查看消息历史 |
| `:Noice dismiss` | 关闭所有通知 |

### nvim-notify
- **仓库**: rcarriga/nvim-notify
- **作用**: 替换 `vim.notify`，右上角 fade 动画通知
- **配置**: compact 样式，3 秒超时，最大宽度 50

---

## LSP 安装管理

### mason.nvim
- **仓库**: williamboman/mason.nvim
- **作用**: 一键安装 LSP server、formatter、linter

| 命令 | 功能 |
|---|---|
| `:Mason` | 打开安装 UI |
| `:MasonInstall <name>` | 安装指定 server |
| `:MasonUpdate` | 更新已安装 server |
| `:MasonUninstall <name>` | 卸载 |

- **已自动安装**: `clangd` · `lua_ls` · `pyright` · `bashls`

### mason-lspconfig.nvim
- **仓库**: williamboman/mason-lspconfig.nvim
- **作用**: 桥接 mason 与 neovim 内置 LSP，确保 server 名称映射正确

> neovim 0.11+ 内置 `vim.lsp.config` / `vim.lsp.enable`，本配置**不依赖** nvim-lspconfig。

---

## 文件树

### neo-tree.nvim
- **仓库**: nvim-neo-tree/neo-tree.nvim（v3.x）
- **依赖**: plenary.nvim · nvim-web-devicons · nui.nvim

| 键位 | 功能 |
|---|---|
| `<leader>b` | 打开 / 关闭文件树 |
| `<leader>B` | 在文件树中定位当前文件 |
| 树内 `gs` | 在选中目录内 grep（调用 telescope）|
| 树内 `gf` | 在选中目录内查找文件（调用 telescope）|
| 树内 `a` | 新建文件 |
| 树内 `d` | 删除文件 |
| 树内 `r` | 重命名 |
| 树内 `<CR>` | 打开文件 |

---

## 模糊搜索

### telescope.nvim
- **仓库**: nvim-telescope/telescope.nvim
- **依赖**: plenary.nvim · telescope-fzf-native.nvim（需 `make` 编译加速）

| 键位 | 功能 |
|---|---|
| `<leader>ff` | 查找文件名 |
| `<leader>fg` | 全项目 grep |
| `<leader>fd` | 指定目录 grep（手动输入路径）|
| `<leader>fb` | 已打开的 buffer 列表 |
| `<leader>fr` | 最近打开的文件 |
| `<leader>fs` | 当前文件 LSP 符号 |
| `<leader>fS` | 工作区 LSP 符号 |

**telescope 窗口内**:

| 键位 | 功能 |
|---|---|
| `Ctrl+n/p` | 上下选择 |
| `Ctrl+x` | 水平分屏打开 |
| `Ctrl+v` | 垂直分屏打开 |
| `Ctrl+t` | 新标签页打开 |
| `Esc` | 关闭 |

---

## 语法高亮

### nvim-treesitter
- **仓库**: nvim-treesitter/nvim-treesitter（v1，新 API）
- **已安装语言**: c · cpp · lua · python · bash · json · yaml · markdown · toml
- **注意**: v1 移除了 `nvim-treesitter.configs`，highlight/indent 由 neovim 内置处理
- **依赖**: `tree-sitter` CLI（`~/.local/bin/tree-sitter` v0.24.7）

| 命令 | 功能 |
|---|---|
| `:TSInstall <lang>` | 安装语言解析器 |
| `:TSUpdate` | 更新所有解析器 |

### nvim-treesitter-context
- **仓库**: nvim-treesitter/nvim-treesitter-context
- **作用**: Sticky Scroll，滚动时顶部固定显示当前函数 / 类名
- **配置**: max_lines = 5

---

## 自动补全

### nvim-cmp（NvChad 风格）
- **仓库**: hrsh7th/nvim-cmp
- **补全来源**:

| 来源 | 标签 | 说明 |
|---|---|---|
| cmp-nvim-lsp | `󰒕 LSP` | LSP 补全（主要）|
| cmp_luasnip | ` Snip` | 代码片段 |
| cmp-buffer | `󰓩 Buf` | 当前 buffer 词语 |
| cmp-path | `󰝰 Path` | 文件路径 |
| cmp-cmdline | — | `:` 命令行 / `/` 搜索补全 |

**补全窗口**:
- 图标单独一列（颜色按 kind 区分：函数黄、类型青、变量蓝、宏紫…）
- 圆角边框，深色背景（`#1a1d27`），selected 行加粗
- 右侧显示来源标签

| 键位 | 功能 |
|---|---|
| `Tab` | 接受当前选中项 |
| `Enter` | 仅在显式选中时接受 |
| `Ctrl+Space` | 手动触发补全 |
| `Ctrl+e` | 关闭补全菜单 |
| `Ctrl+n/p` | 上下选择 |
| `Ctrl+d/u` | 滚动文档预览 |

- **ghost_text**: 行内灰色预览补全内容

### lspkind.nvim
- **仓库**: onsails/lspkind.nvim
- **作用**: 提供 VSCode 风格补全图标，配合 nvim-cmp 使用

### LuaSnip
- **仓库**: L3MON4D3/LuaSnip
- **作用**: 代码片段引擎，clangd snippet 补全依赖此插件

---

## 代码格式化

### conform.nvim
- **仓库**: stevearc/conform.nvim

| 文件类型 | Formatter |
|---|---|
| c / cpp | clang-format |
| lua | stylua |
| python | black |
| sh | shfmt |

| 键位 | 功能 |
|---|---|
| `<leader>cf` | 格式化当前文件（异步）|

---

## 代码导航

### glance.nvim
- **仓库**: dnlhc/glance.nvim
- **作用**: 内联 Peek 窗口，不跳走预览定义 / 引用（对应 VSCode peek）

| 键位 | 功能 |
|---|---|
| `gd` | Peek 定义 |
| `gr` | Peek 引用 |
| `gi` | Peek 实现 |
| `gt` | Peek 类型定义 |
| `gD` | 跳转到声明（内置）|

**glance 窗口内**:

| 键位 | 功能 |
|---|---|
| `<CR>` | 跳转到选中位置 |
| `q` / `Esc` | 关闭 |
| `Tab` | 切换 list / preview 焦点 |

---

## 符号大纲

### aerial.nvim
- **仓库**: stevearc/aerial.nvim
- **作用**: 右侧符号大纲面板（对应 VSCode Outline）

| 键位 | 功能 |
|---|---|
| `<leader>o` | 打开 / 关闭符号大纲 |
| `{` / `}` | 跳转上一个 / 下一个符号 |
| `<CR>` | 跳转到符号位置 |

---

## 诊断

### trouble.nvim
- **仓库**: folke/trouble.nvim
- **作用**: 结构化诊断列表（对应 VSCode Problems 面板）

| 键位 | 功能 |
|---|---|
| `<leader>xx` | 全项目诊断列表 |
| `<leader>xb` | 当前 buffer 诊断列表 |
| `[d` / `]d` | 上一个 / 下一个诊断（内置）|
| `<leader>dl` | 光标处诊断浮窗（内置）|

---

## Git

### gitsigns.nvim
- **仓库**: lewis6991/gitsigns.nvim
- **作用**: 行号区显示变更标记，提供 hunk 操作

| 键位 | 功能 |
|---|---|
| `]c` / `[c` | 下一个 / 上一个 hunk |
| `<leader>gb` | blame 当前行 |
| `<leader>gp` | 预览 hunk diff |
| `<leader>gs` | stage 当前 hunk |
| `<leader>gr` | reset 当前 hunk |

---

## 状态栏

### lualine.nvim
- **仓库**: nvim-lualine/lualine.nvim
- **主题**: tokyonight / globalstatus
- **显示内容**:
  - 左：分支名 · diff 统计
  - 中：文件路径 · LSP/TSInstall 实时进度（蓝色）
  - 右：诊断数 · 编码 · 文件类型

---

## 进度显示

### fidget.nvim
- **仓库**: j-hui/fidget.nvim
- **作用**: 右下角浮窗显示 LSP `$/progress` 通知
  - clangd 索引进度
  - TSInstall 解析器下载进度
- **配置**: 完成后保留 3 秒，最多 8 条并发，事件驱动

---

## 视觉辅助

### indent-blankline.nvim
- **仓库**: lukas-reineke/indent-blankline.nvim
- **作用**: 缩进参考线 + 当前作用域高亮（对应 VSCode indentRainbow）

### rainbow-delimiters.nvim
- **仓库**: HiPhish/rainbow-delimiters.nvim
- **作用**: 括号配对着色，嵌套层级不同颜色（对应 VSCode bracketPairColorization）

---

## AI 补全

### copilot.lua
- **仓库**: zbirenbaum/copilot.lua
- **触发**: InsertEnter 时懒加载

| 键位 | 功能 |
|---|---|
| `Alt+l` | 接受当前建议 |
| `Alt+]` | 下一条建议 |
| `Alt+[` | 上一条建议 |
| `Ctrl+]` | 取消建议 |

> 首次使用执行 `:Copilot auth` 完成 GitHub 授权。

---

## CMake

### cmake-tools.nvim
- **仓库**: Civitasv/cmake-tools.nvim
- **触发**: 打开 cmake / c / cpp 文件且 cwd 含 `CMakeLists.txt`
- **构建目录**: `build/${variant:buildType}`（如 `build/Debug`）
- **自动生成**: `compile_commands.json`，clangd 直接读取
- **executor / runner**: 均使用底部水平分屏终端（高度 12）

| 键位 | 功能 |
|---|---|
| `<leader>mg` | CMake Generate |
| `<leader>mb` | CMake Build（`-j24`）|
| `<leader>mr` | CMake Run |
| `<leader>md` | CMake Debug（需 DAP）|
| `<leader>mt` | 选择 Build Target |
| `<leader>ms` | 选择 Build Type |
| `<leader>mx` | CMake Clean |
| `<leader>mo` | 打开构建输出窗口 |
| `<leader>mq` | CMake Quick Start（新建项目）|

**CMake Quick Start 流程**:
```
:CMakeQuickStart  →  输入项目名 → 选语言(cpp/c) → 选目录
自动生成：CMakeLists.txt · src/main.cpp · .gitignore
```
> 注意：需从项目根目录打开 nvim，或用 `:cd <项目路径>` 切换后再执行 CMake 命令。

---

## 快捷键提示

### which-key.nvim
- **仓库**: folke/which-key.nvim
- **作用**: 按下 `<leader>` 后弹出可用快捷键面板

---

## 内置功能（无需插件）

### neovim 0.11+ 内置 LSP

| 功能 | API |
|---|---|
| 配置 LSP server | `vim.lsp.config()` |
| 启用 LSP server | `vim.lsp.enable()` |
| Inlay Hints | `vim.lsp.inlay_hint.enable()` |
| 语义高亮 | LSP semantic tokens（clangd 提供）|
| OSC 52 剪贴板 | `vim.ui.clipboard.osc52` |

### LSP 快捷键（buffer-local，LSP 挂载后生效）

| 键位 | 功能 |
|---|---|
| `K` | Hover doc（noice 渲染）|
| `gD` | 跳转到声明 |
| `<leader>rn` | 重命名符号 |
| `<leader>ca` | Code action |
| `<leader>ih` | 切换 Inlay Hints |

### 已配置 LSP server

| Server | 语言 | root 标识 |
|---|---|---|
| clangd | C / C++ | `compile_commands.json` · `.clangd` · `CMakeLists.txt` · `.git` |
| lua_ls | Lua | `.luarc.json` · `.git` |
| pyright | Python | `pyproject.toml` · `setup.py` · `.git` |
| bashls | Bash / sh | `.git` |

---

## 剪贴板自动适配

启动时按优先级自动选择方案：

| 优先级 | 环境 | 方案 | 备注 |
|---|---|---|---|
| 1 | tmux + allow-passthrough | OSC 52 穿透 | 需 `tmux.conf`: `set -g allow-passthrough on` |
| 2 | tmux 普通模式 | tmux buffer | `prefix+]` 粘贴 |
| 3 | Wayland | wl-clipboard | 需安装 `wl-clipboard` |
| 4 | X11 | xclip / xsel | 优先 xclip |
| 5 | SSH · WSL · Windows Terminal | OSC 52 | 当前环境默认走此项 |

查看当前使用方案：`:lua print(vim.g.clipboard.name)`

---

## 全局快捷键速查

| 键位 | 功能 |
|---|---|
| `<leader>w` | 保存 |
| `<leader>q` | 关闭当前 buffer |
| `<leader>Q` | 退出 vim |
| `<S-h>` / `<S-l>` | 切换上 / 下一个 buffer |
| `<leader>1`–`9` | 直接跳到第 N 个 buffer tab |
| `<leader>sv` | 垂直分屏 |
| `<leader>sh` | 水平分屏 |
| `Ctrl+h/j/k/l` | 窗口间移动 |

---

## 文件结构

| 文件 | 作用 |
|---|---|
| `~/.config/nvim/init.lua` | 主配置文件 |
| `~/.config/nvim/lazy-lock.json` | 插件版本锁定（自动生成）|
| `~/.config/nvim/PLUGINS.md` | 本文档 |
| `ace_engine/.nvim.lua` | OH 项目覆盖配置（需 `:trust` 授权）|
