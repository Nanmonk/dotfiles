# dotfiles

Neovim 0.12.1 + tmux + zsh 个人开发环境配置。

## 包含内容

| 文件 | 说明 |
|---|---|
| `.zshrc` | Oh My Zsh + fzf + z.lua |
| `.tmux.conf` | tmux（Prefix = Ctrl+a）|
| `nvim/` | Neovim 0.12.1 完整配置 |

## 系统依赖

```bash
# Ubuntu / Debian
sudo apt install git make ripgrep lua5.3 zsh curl
```

| 工具 | 说明 |
|---|---|
| Neovim ≥ 0.12.1 | [GitHub Releases](https://github.com/neovim/neovim/releases) |
| ripgrep | telescope / fzf 搜索后端 |
| lua | z.lua 运行依赖 |
| Nerd Font | 图标正常显示，终端字体需设置为任意 Nerd Font |

## 一键安装

```bash
git clone https://github.com/Nanmonk/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

`install.sh` 自动完成：
- 链接 `.zshrc` `.tmux.conf` `nvim/`（原文件备份到 `~/.dotfiles_backup/`）
- 安装 Oh My Zsh（若未安装）
- 安装 OMZ 插件：zsh-autosuggestions · zsh-completions · fzf-tab
- 安装 fzf（`~/.fzf/`）
- 安装 z.lua（`~/Tools/z.lua/`）
- 安装 TPM（tmux 插件管理器）

## 安装后步骤

```bash
# 1. 重载 shell
source ~/.zshrc

# 2. 安装 tmux 插件
tmux
# 进入后按 Ctrl+a I

# 3. 安装 Neovim 插件
nvim
# 等待 lazy.nvim 完成后执行：
# :Mason        → 确认 LSP server 已安装
# :Copilot auth → GitHub Copilot 授权（首次）
```

## 文件结构

```
dotfiles/
├── install.sh            # 一键安装脚本
├── .gitignore
├── .zshrc                # zsh 配置
├── .tmux.conf            # tmux 配置
└── nvim/
    ├── init.lua          # Neovim 主配置
    ├── lazy-lock.json    # 插件版本锁定
    ├── README.md         # Neovim 插件说明
    ├── PLUGINS.md        # 完整插件键位表
    └── VSCODE_KEYMAP.md  # VSCode → Neovim 对照表
```

## 主要特性

**zsh**
- Oh My Zsh，插件：autosuggestions · completions · fzf-tab
- z.lua 目录跳转（`z <关键词>`）
- fzf：TokyoNight 配色，ripgrep 后端，Ctrl+R 历史 / Ctrl+T 文件 / Alt+C 目录

**tmux**
- Prefix `Ctrl+a`，TokyoNight Night 状态栏
- 智能 `Ctrl+hjkl`：neovim 内透传，外部切面板
- tmux-resurrect 会话持久化，tmux-continuum 自动保存

**Neovim**
- 主题 TokyoNight Night，23 个插件
- LSP：clangd · lua_ls · pyright · bashls
- 剪贴板自动适配 tmux / Wayland / X11 / OSC 52

## OpenHarmony 项目专属

`ace_engine/.nvim.lua` 为 OH 项目专属覆盖，存放在 ace_engine 仓库中，
进入该目录时 Neovim 自动加载（首次需 `:trust` 授权）。
