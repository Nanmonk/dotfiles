# VSCode → Neovim 快捷键对照表

> 当前 neovim 配置，leader = `Space`

---

## 文件 / 搜索

| VSCode | 操作 | Neovim |
|---|---|---|
| `Ctrl+P` | 按文件名查找 | `<Space>ff` |
| `Ctrl+Shift+F` | 全项目 grep | `<Space>fg` |
| `Ctrl+Shift+E` | 侧边栏文件树 | `\`（反斜杠）|
| `Ctrl+Shift+P` | 命令面板 | `:` 然后输入命令（noice 浮窗）|
| `Ctrl+Tab` | 切换下一个文件 | `<Shift>l` |
| `Shift+Ctrl+Tab` | 切换上一个文件 | `<Shift>h` |
| `Ctrl+W` | 关闭当前文件 | `<Space>q` |
| `Alt+数字` | 跳到第 N 个 tab | `<Space>1`–`9` |
| `Ctrl+\` | 垂直分屏 | `<Space>sv` |
| — | 在文件树中定位当前文件 | `<Space>e` |
| 右键 → Copy Path | 复制绝对路径 | `<Space>ya` |
| 右键 → Copy Relative Path | 复制相对路径 | `<Space>yr` |
| 右键 → Copy Filename | 复制文件名 | `<Space>yn` |
| — | 字母跳转选 buffer | `<Space>bp` |
| — | 关闭其他所有 buffer | `<Space>bo` |
| `Ctrl+Shift+O` | 当前文件符号列表 | `<Space>fs` |
| `Ctrl+T` | 工作区符号搜索 | `<Space>fS` |
| `Ctrl+R`（最近文件）| 最近打开的文件 | `<Space>fr` |

---

## 编辑

| VSCode | 操作 | Neovim |
|---|---|---|
| `Shift+Alt+F` | 格式化文件 | `<Space>cf` |
| `Ctrl+/` | 切换行注释 | `gcc`（normal）/ `gc`（visual）需安装 mini.comment 或类似插件，**当前未配** |
| `Ctrl+D` | 选中下一个相同词 | `*` 高亮 + `cgn` 依次替换；或 `<C-n>` 需插件 |
| `Alt+↑/↓` | 移动当前行 | `:m .+1` / `:m .-2`；**当前未配快捷键** |
| `Ctrl+Z` | 撤销 | `u` |
| `Ctrl+Y` | 重做 | `<C-r>` |
| `Ctrl+S` | 保存 | `<Space>w` |
| `Ctrl+A` | 全选 | `ggVG` |
| `Ctrl+X/C/V` | 剪切/复制/粘贴 | `d`/`y`/`p`（寄存器）；系统剪贴板：`"+d` `"+y` `"+p` |
| `Tab` / `Shift+Tab` | 增加/减少缩进 | `>>` / `<<`（normal）；`>` / `<`（visual 可多行）|
| `Ctrl+[` / `Ctrl+]` | 缩进 | 同上 |
| `Ctrl+F` | 当前文件内搜索 | `/pattern` 然后 `n`/`N` |
| `Ctrl+H` | 当前文件替换 | `:%s/old/new/gc` |
| `Ctrl+Shift+H` | 全项目替换 | telescope grep 定位后用 quickfix + `:cdo s/old/new/gc` |

---

## 代码智能（LSP）

| VSCode | 操作 | Neovim |
|---|---|---|
| `F12` | 跳转到定义 | `gd`（glance peek）|
| `Alt+F12` | Peek 定义（不跳走）| `gd`（glance，原地显示）|
| `Shift+F12` | 查找所有引用 | `gr`（glance）|
| `F2` | 重命名符号 | `<Space>rn` |
| `Ctrl+.` | 快速修复 / Code Action | `<Space>ca` |
| `K`（hover）| 查看文档 | `K`（noice 渲染）|
| `Ctrl+Shift+Space` | 触发参数提示 | 自动触发；或 `<C-Space>` 强制触发补全 |
| 点击 `●` 错误 | 查看诊断 | `<Space>dl`（浮窗）/ `<Space>xx`（列表）|
| `]E` / `[E` | 跳转下/上一个错误 | `]d` / `[d` |
| 跳转实现 | Peek 实现 | `gi` |
| 跳转类型定义 | Peek 类型 | `gt` |

---

## 导航 / 视图

| VSCode | 操作 | Neovim |
|---|---|---|
| `Ctrl+G` | 跳转到行号 | `:<行号>` 或 `<行号>G` |
| `Ctrl+Home` | 跳到文件开头 | `gg` |
| `Ctrl+End` | 跳到文件结尾 | `G` |
| `Ctrl+K M` | 切换语言模式 | `:set ft=<语言>` |
| `Ctrl+K Ctrl+0` | 折叠所有 | `zM` |
| `Ctrl+K Ctrl+J` | 展开所有 | `zR` |
| `Ctrl+Shift+\` | 跳到匹配括号 | `%` |
| Outline 面板 | 符号大纲 | `<Space>o`（aerial）|
| Problems 面板 | 诊断列表 | `<Space>xx` / `<Space>xb` |
| — | 上/下一个 git hunk | `]c` / `[c` |
| — | 查看 git blame | `<Space>gb` |

---

## 终端 / 窗口

| VSCode | 操作 | Neovim |
|---|---|---|
| `` Ctrl+` `` | 打开终端 | `:terminal` 或 `:split \| terminal` |
| `Ctrl+H/J/K/L` | 窗口间移动 | `<C-h/j/k/l>` |
| — | 水平分屏 | `<Space>sh` |
| — | 垂直分屏 | `<Space>sv` |

---

## Neovim 独有（VSCode 无对应）

| 键位 | 功能 |
|---|---|
| `\` | 开/关文件树 |
| `<Space>bp` | 字母跳转选 buffer（每个 tab 显示字母，按字母秒跳）|
| `ciw` / `caw` | 修改当前单词（in/around word）|
| `di(` / `da(` | 删除括号内容 |
| `ysiw"` | 给当前单词加引号（需 surround 插件，**当前未配**）|
| `q<letter>` / `@<letter>` | 录制/回放宏 |
| `.` | 重复上一次操作 |
| `<C-o>` / `<C-i>` | 跳转历史后退/前进（比 VSCode Alt+← 好用）|
| `m<letter>` / `'<letter>` | 设置/跳转书签 |
| `zz` / `zt` / `zb` | 当前行滚到屏幕中/顶/底 |

---

## 当前配置缺失、VSCode 有的功能

| VSCode 功能 | 状态 | 补充方案 |
|---|---|---|
| 行注释 `Ctrl+/` | **未配** | 安装 `echasnovski/mini.comment` |
| 移动行 `Alt+↑↓` | **未配** | 加 keymap：`<A-j>` → `:m .+1<CR>==` |
| 多光标 `Ctrl+D` | **未配** | 安装 `mg979/vim-visual-multi` |
| 图形化调试 | **未配** | 安装 `mfussenegger/nvim-dap` + `rcarriga/nvim-dap-ui` |
| GitLens inline blame | 部分 | `<Space>gb` 只看当前行，无持久显示 |

---

## 文件树快捷键（`\` 打开后）

| 键位 | 功能 |
|---|---|
| `<CR>` | 打开文件 |
| `a` | 新建文件 |
| `d` | 删除文件 |
| `r` | 重命名 |
| `gs` | 在选中目录内 grep |
| `gf` | 在选中目录内查找文件 |
| `\` 再按 | 关闭文件树 |
