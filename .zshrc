# ================================================================
# ~/.zshrc — Oh My Zsh + fzf + z.lua
# ================================================================

# ── Oh My Zsh ───────────────────────────────────────────────────
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

plugins=(
  git
  zsh-autosuggestions
  zsh-completions
  fzf-tab
  ubuntu
)

source "$ZSH/oh-my-zsh.sh"

# ── 编辑器 ──────────────────────────────────────────────────────
export EDITOR="nvim"
export VISUAL="nvim"

# ── PATH ────────────────────────────────────────────────────────
export PATH="$HOME/.local/bin:$HOME/.fzf/bin:$PATH"

# ── NVM ─────────────────────────────────────────────────────────
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ]          && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# ── fzf ─────────────────────────────────────────────────────────
[ -f "$HOME/.fzf.zsh" ] && source "$HOME/.fzf.zsh"

# rg 作为默认搜索后端（比 find 快，自动忽略 .gitignore）
export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='find . -type d -not -path "*/.git/*" 2>/dev/null'

# TokyoNight Night 配色 + 常用按键绑定
export FZF_DEFAULT_OPTS="
  --height=40% --layout=reverse --border=rounded --info=inline
  --prompt='  ' --pointer='▶' --marker='✓'
  --color=bg+:#292e42,bg:#1a1b26,spinner:#7dcfff,hl:#ff9e64
  --color=fg:#c0caf5,header:#ff9e64,info:#7dcfff,pointer:#7dcfff
  --color=marker:#9ece6a,fg+:#c0caf5,prompt:#7aa2f7,hl+:#ff9e64
  --bind='ctrl-/:toggle-preview'
  --bind='ctrl-u:preview-half-page-up'
  --bind='ctrl-d:preview-half-page-down'
"

# Ctrl+R 历史搜索预览
export FZF_CTRL_R_OPTS="--preview='echo {}' --preview-window=down:3:wrap"

# ── z.lua ───────────────────────────────────────────────────────
# 安装：git clone https://github.com/skywind3000/z.lua ~/Tools/z.lua
[ -f "$HOME/Tools/z.lua/z.lua" ] && \
  eval "$(lua "$HOME/Tools/z.lua/z.lua" --init zsh once enhanced)"

# ── Git aliases ─────────────────────────────────────────────────
alias gst='git status'
alias gcm='git commit -s -m'
alias gca='git commit --amend'
alias gd='git diff'
alias gr.='git restore .'
alias grs='git reset --soft HEAD~1'
alias grh='git reset --hard HEAD~1'
alias gaa='git add .'
alias gbr='git branch'
alias gsw='git switch'
alias gco='git checkout'
alias gl='git log'
alias glo='git log --oneline'

# ── 通用 aliases ─────────────────────────────────────────────────
alias v='nvim'
alias vim='nvim'
alias ll='ls -lh --color=auto'
alias la='ls -lha --color=auto'
