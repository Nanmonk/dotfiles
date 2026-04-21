# Neovim 0.12.1 配置

基于 lazy.nvim 的现代 Neovim 配置，面向 C/C++（OpenHarmony ACE Engine）开发，同时支持 Lua、Python、Bash 项目。

## 依赖

| 工具 | 用途 | 安装 |
|---|---|---|
| Neovim ≥ 0.12.1 | 编辑器本体 | [GitHub Releases](https://github.com/neovim/neovim/releases) |
| git | lazy.nvim 插件下载 | `apt install git` |
| make | telescope-fzf-native 编译 | `apt install make` |
| tree-sitter CLI | nvim-treesitter v1 解析器编译 | `~/.local/bin/tree-sitter`（v0.24.7） |
| ripgrep | telescope grep 后端 | `apt install ripgrep` |
| fd | telescope 文件查找加速（可选）| `apt install fd-find` |
| [Nerd Font](https://www.nerdfonts.com/) | 图标正常显示 | 终端字体设置为任意 Nerd Font |

> **剪贴板**：自动检测环境，支持 tmux / Wayland / X11 / OSC 52（SSH、WSL、Windows Terminal）。无需手动配置。

## 安装

```bash
# 备份旧配置（如有）
mv ~/.config/nvim ~/.config/nvim.bak

# 克隆本配置
git clone <your-repo> ~/.config/nvim

# 启动 Neovim，lazy.nvim 会自动安装所有插件
nvim
```

首次启动后：
1. 等待 lazy.nvim 完成插件安装
2. `:Mason` → 确认 `clangd` `lua_ls` `pyright` `bashls` 已安装
3. `:TSInstall` 会自动触发，等待解析器下载完成
4. C/C++ 项目需要 `compile_commands.json`，用 CMake 项目可通过 `<Space>mg` 生成

## 文件结构

```
~/.config/nvim/
├── init.lua            # 主配置（插件 + LSP + 快捷键）
├── lazy-lock.json      # 插件版本锁定（自动生成）
├── README.md           # 本文档
├── PLUGINS.md          # 插件详细说明与完整键位表
└── VSCODE_KEYMAP.md    # VSCode → Neovim 快捷键对照表

# OpenHarmony 项目专属覆盖
foundation/arkui/ace_engine/.nvim.lua   # 预编译 clangd/clang-format 路径覆盖
```

## 快速键位参考

> `<leader>` = `Space`

### 文件 / 搜索

| 键位 | 功能 |
|---|---|
| `\` | 开 / 关文件树 |
| `<Space>e` | 在文件树中定位当前文件 |
| `<Space>ff` | 按文件名查找（≈ VSCode `Ctrl+P`）|
| `<Space>fg` | 全项目 grep（≈ VSCode `Ctrl+Shift+F`）|
| `<Space>fr` | 最近打开的文件 |
| `<Space>fb` | 已打开的 buffer 列表 |

### Buffer / 标签页

| 键位 | 功能 |
|---|---|
| `Shift+h` / `Shift+l` | 上 / 下一个 buffer |
| `<Space>1`–`9` | 直接跳到第 N 个 tab |
| `<Space>q` | 关闭当前 buffer |
| `<Space>Q` | 退出 vim |

### 代码智能（LSP）

| 键位 | 功能 |
|---|---|
| `K` | Hover 文档 |
| `gd` | Peek 定义（不跳走）|
| `gr` | Peek 引用 |
| `<Space>rn` | 重命名符号 |
| `<Space>ca` | Code Action |
| `]d` / `[d` | 下 / 上一个诊断 |
| `<Space>xx` | 诊断列表面板 |
| `<Space>o` | 符号大纲 |

### 编辑

| 键位 | 功能 |
|---|---|
| `<Space>cf` | 格式化文件（≈ VSCode `Shift+Alt+F`）|
| `<Space>w` | 保存 |
| `<Space>sv` / `<Space>sh` | 垂直 / 水平分屏 |
| `Ctrl+h/j/k/l` | 窗口间移动 |

### CMake

| 键位 | 功能 |
|---|---|
| `<Space>mg` | CMake Generate（生成 compile_commands.json）|
| `<Space>mb` | Build（-j24）|
| `<Space>mr` | Run |
| `<Space>mq` | Quick Start（新建项目）|

## LSP 支持

| 语言 | Server | root 标识 |
|---|---|---|
| C / C++ | clangd | `compile_commands.json` · `.clangd` · `CMakeLists.txt` |
| Lua | lua_ls | `.luarc.json` · `.git` |
| Python | pyright | `pyproject.toml` · `setup.py` · `.git` |
| Bash | bashls | `.git` |

## OpenHarmony 项目适配

`ace_engine/.nvim.lua` 在进入该目录时自动加载（需首次执行 `:trust` 授权），覆盖：

- clangd → 预编译版本，`--compile-commands-dir=out/rk3568`，`-j=24`
- clang-format → 预编译版本
- telescope → 排除 `out/` `prebuilts/` `third_party/` `.repo/`

## 详细文档

- 完整插件列表与键位：[PLUGINS.md](PLUGINS.md)
- VSCode 用户迁移对照：[VSCODE_KEYMAP.md](VSCODE_KEYMAP.md)
