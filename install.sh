#!/usr/bin/env bash
# dotfiles 安装脚本
# 用法：bash install.sh
# 幂等：重复执行安全，已存在的 symlink 会跳过

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

info()    { printf "\033[34m[INFO]\033[0m  %s\n" "$*"; }
success() { printf "\033[32m[OK]\033[0m    %s\n" "$*"; }
warn()    { printf "\033[33m[WARN]\033[0m  %s\n" "$*"; }

# 创建 symlink，原文件存在则备份
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"

  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    success "已链接，跳过：$dst"
    return
  fi

  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dst" "$BACKUP_DIR/"
    warn "已备份原文件：$dst → $BACKUP_DIR/"
  fi

  ln -sf "$src" "$dst"
  success "链接：$dst → $src"
}

# ── 链接配置文件 ───────────────────────────────────────────────
info "开始链接 dotfiles..."

link "$DOTFILES/.zshrc"      "$HOME/.zshrc"
link "$DOTFILES/.tmux.conf"  "$HOME/.tmux.conf"
link "$DOTFILES/nvim"        "$HOME/.config/nvim"

# ── Oh My Zsh ─────────────────────────────────────────────────
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  info "安装 Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
  success "Oh My Zsh 安装完成"
else
  success "Oh My Zsh 已存在，跳过"
fi

# ── OMZ 插件 ──────────────────────────────────────────────────
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

clone_plugin() {
  local repo="$1" dir="$2"
  if [ ! -d "$dir" ]; then
    info "安装插件：$(basename "$dir")..."
    git clone --depth=1 "$repo" "$dir"
    success "$(basename "$dir") 安装完成"
  else
    success "$(basename "$dir") 已存在，跳过"
  fi
}

clone_plugin https://github.com/zsh-users/zsh-autosuggestions \
  "$ZSH_CUSTOM/plugins/zsh-autosuggestions"

clone_plugin https://github.com/zsh-users/zsh-completions \
  "$ZSH_CUSTOM/plugins/zsh-completions"

clone_plugin https://github.com/Aloxaf/fzf-tab \
  "$ZSH_CUSTOM/plugins/fzf-tab"

# ── fzf ───────────────────────────────────────────────────────
if [ ! -d "$HOME/.fzf" ]; then
  info "安装 fzf..."
  git clone --depth=1 https://github.com/junegunn/fzf.git "$HOME/.fzf"
  "$HOME/.fzf/install" --key-bindings --completion --no-update-rc
  success "fzf 安装完成"
else
  success "fzf 已存在，跳过"
fi

# ── z.lua ─────────────────────────────────────────────────────
ZLUA_DIR="$HOME/Tools/z.lua"
if [ ! -d "$ZLUA_DIR" ]; then
  info "安装 z.lua..."
  mkdir -p "$HOME/Tools"
  git clone --depth=1 https://github.com/skywind3000/z.lua "$ZLUA_DIR"
  success "z.lua 安装完成"
else
  success "z.lua 已存在，跳过"
fi

# ── TPM（tmux 插件管理器）─────────────────────────────────────
TPM_DIR="$HOME/.tmux/plugins/tpm"
if [ ! -d "$TPM_DIR" ]; then
  info "安装 TPM..."
  git clone --depth=1 https://github.com/tmux-plugins/tpm "$TPM_DIR"
  success "TPM 安装完成"
else
  success "TPM 已存在，跳过"
fi

# ── 检查工具 ──────────────────────────────────────────────────
echo ""
info "检查依赖..."
for tool in nvim rg lua git make; do
  if command -v "$tool" &>/dev/null; then
    success "$tool: $(command -v "$tool")"
  else
    warn "$tool: 未安装"
  fi
done

echo ""
info "完成！后续步骤："
echo "  1. 重启终端或执行 source ~/.zshrc"
echo "  2. 启动 tmux，按 Ctrl+a I 安装 tmux 插件"
echo "  3. 启动 nvim，等待 lazy.nvim 自动安装插件"
echo "  4. nvim 内执行 :Mason 确认 LSP server 已安装"
echo "  5. 首次使用 Copilot 执行 :Copilot auth"
