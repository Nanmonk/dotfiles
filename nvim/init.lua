-- ================================================================
-- Neovim 0.12.1 Config
-- ================================================================

-- ── 基础选项 ────────────────────────────────────────────────
vim.g.mapleader      = " "
vim.g.maplocalleader = " "

local o = vim.opt
o.number         = true
o.relativenumber = true
o.tabstop        = 4
o.shiftwidth     = 4
o.expandtab      = true
o.colorcolumn    = "120"
o.scrolloff      = 8
o.sidescrolloff  = 8
o.signcolumn     = "yes"
o.termguicolors  = true
o.updatetime     = 200
o.timeoutlen     = 300
o.splitright     = true
o.splitbelow     = true
o.ignorecase     = true
o.smartcase      = true
o.cursorline     = true
o.wrap           = false
o.undofile       = true
-- 剪贴板自动适配：tmux / Wayland / X11 / OSC52(SSH·WSL·Windows Terminal)
local function setup_clipboard()
  -- 1. tmux 环境
  if vim.env.TMUX then
    local passthrough = vim.fn.system("tmux show-option -gv allow-passthrough 2>/dev/null"):gsub("%s+", "")
    local set_cb      = vim.fn.system("tmux show-option -gv set-clipboard 2>/dev/null"):gsub("%s+", "")
    -- allow-passthrough（tmux 3.3+）或 set-clipboard on（tmux 3.2+）均可穿透 OSC 52
    if passthrough == "on" or passthrough == "all"
        or set_cb == "on" or set_cb == "external" then
      vim.g.clipboard = {
        name  = "OSC 52 (tmux)",
        copy  = { ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
                   ["*"] = require("vim.ui.clipboard.osc52").copy("*") },
        paste = { ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
                   ["*"] = require("vim.ui.clipboard.osc52").paste("*") },
      }
    else
      -- 兜底：tmux 自身 buffer（prefix+] 粘贴）
      vim.g.clipboard = {
        name  = "tmux",
        copy  = { ["+"] = { "tmux", "load-buffer", "-" },
                   ["*"] = { "tmux", "load-buffer", "-" } },
        paste = { ["+"] = { "tmux", "save-buffer", "-" },
                   ["*"] = { "tmux", "save-buffer", "-" } },
      }
    end
    return
  end

  -- 2. Wayland
  if vim.env.WAYLAND_DISPLAY and vim.fn.executable("wl-copy") == 1 then
    vim.g.clipboard = {
      name  = "wl-clipboard",
      copy  = { ["+"] = { "wl-copy", "--type", "text/plain" },
                 ["*"] = { "wl-copy", "--primary", "--type", "text/plain" } },
      paste = { ["+"] = { "wl-paste", "--no-newline" },
                 ["*"] = { "wl-paste", "--no-newline", "--primary" } },
    }
    return
  end

  -- 3. X11
  if vim.env.DISPLAY then
    if vim.fn.executable("xclip") == 1 then
      vim.g.clipboard = {
        name  = "xclip",
        copy  = { ["+"] = { "xclip", "-selection", "clipboard" },
                   ["*"] = { "xclip", "-selection", "primary" } },
        paste = { ["+"] = { "xclip", "-selection", "clipboard", "-o" },
                   ["*"] = { "xclip", "-selection", "primary",   "-o" } },
      }
      return
    elseif vim.fn.executable("xsel") == 1 then
      vim.g.clipboard = {
        name  = "xsel",
        copy  = { ["+"] = { "xsel", "--clipboard", "--input" },
                   ["*"] = { "xsel", "--primary",   "--input" } },
        paste = { ["+"] = { "xsel", "--clipboard", "--output" },
                   ["*"] = { "xsel", "--primary",   "--output" } },
      }
      return
    end
  end

  -- 4. 兜底：OSC 52（SSH · WSL · Windows Terminal 均支持）
  vim.g.clipboard = {
    name  = "OSC 52",
    copy  = { ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
               ["*"] = require("vim.ui.clipboard.osc52").copy("*") },
    paste = { ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
               ["*"] = require("vim.ui.clipboard.osc52").paste("*") },
  }
end

setup_clipboard()
o.clipboard = "unnamedplus"
o.pumheight      = 12
o.completeopt    = { "menu", "menuone", "noselect" }
o.smoothscroll   = true
o.exrc           = true

-- ── Bootstrap lazy.nvim ──────────────────────────────────────
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- ── 插件 ─────────────────────────────────────────────────────
require("lazy").setup({

  -- ── 主题 ──────────────────────────────────────────────────
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    opts = { style = "night" },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight-night")
    end,
  },

  -- ── LSP 安装 ──────────────────────────────────────────────
  { "williamboman/mason.nvim", build = ":MasonUpdate", opts = { ui = { border = "rounded" } } },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = { ensure_installed = { "clangd", "lua_ls", "pyright", "bashls" } },
  },

  -- ── 文件树 ────────────────────────────────────────────────
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
    keys = {
      { "<leader>b",        "<cmd>Neotree toggle<CR>", desc = "Toggle file tree" },
      { "<leader>B", "<cmd>Neotree reveal<CR>", desc = "Reveal in tree" },
    },
    config = function()
      require("neo-tree").setup({
        window = {
          width = 35,
          mappings = {
            ["gs"] = function(state)
              local node = state.tree:get_node()
              local path = node.type == "directory" and node:get_id() or node:get_parent_id()
              require("telescope.builtin").live_grep({ search_dirs = { path } })
            end,
            ["gf"] = function(state)
              local node = state.tree:get_node()
              local path = node.type == "directory" and node:get_id() or node:get_parent_id()
              require("telescope.builtin").find_files({ cwd = path })
            end,
          },
        },
        filesystem = {
          filtered_items  = { hide_dotfiles = false, hide_gitignored = true },
          follow_current_file = { enabled = true },
        },
      })
    end,
  },

  -- ── 模糊搜索 ──────────────────────────────────────────────
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<CR>",  desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>",   desc = "Grep project" },
      { "<leader>fb", "<cmd>Telescope buffers<CR>",     desc = "Buffers" },
      { "<leader>fr", "<cmd>Telescope oldfiles<CR>",    desc = "Recent files" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>",  desc = "Document symbols" },
      { "<leader>fS", "<cmd>Telescope lsp_workspace_symbols<CR>", desc = "Workspace symbols" },
      {
        "<leader>fd",
        function()
          require("telescope.builtin").live_grep({
            search_dirs = { vim.fn.input("Search in: ", vim.fn.getcwd() .. "/", "dir") },
          })
        end,
        desc = "Grep in dir",
      },
    },
    config = function()
      require("telescope").setup({
        defaults = { path_display = { "truncate" }, layout_config = { preview_width = 0.55 } },
      })
      require("telescope").load_extension("fzf")
    end,
  },

  -- ── Treesitter ────────────────────────────────────────────
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup()
      local want = { "c", "cpp", "lua", "python", "bash", "json", "yaml", "markdown", "markdown_inline", "toml" }
      local have = {}
      for _, p in ipairs(require("nvim-treesitter.config").get_installed()) do have[p] = true end
      for _, lang in ipairs(want) do
        if not have[lang] then vim.cmd("TSInstall " .. lang) end
      end
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = { max_lines = 5, mode = "cursor" },
  },

  -- ── 自动补全（NvChad 风格）────────────────────────────────
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "onsails/lspkind.nvim",   -- VSCode 风格图标
    },
    config = function()
      local cmp     = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind")

      cmp.setup({
        snippet = { expand = function(a) luasnip.lsp_expand(a.body) end },

        -- NvChad 风格：圆角边框补全窗口 + 文档窗口
        window = {
          completion    = cmp.config.window.bordered({
            winhighlight = "Normal:CmpPmenu,CursorLine:CmpSel,Search:None",
            scrollbar    = false,
          }),
          documentation = cmp.config.window.bordered({
            winhighlight = "Normal:CmpDoc",
          }),
        },

        -- 图标单独一列，kind 颜色由 CmpItemKind* 高亮控制
        formatting = {
          fields = { "kind", "abbr", "menu" },
          format = function(entry, item)
            local icons = lspkind.symbol_map
            item.kind = "  " .. (icons[item.kind] or "") .. "  "
            if #(item.abbr or "") > 30 then
              item.abbr = item.abbr:sub(1, 29) .. "…"
            end
            item.menu = ({
              nvim_lsp = "󰒕 LSP",
              luasnip  = " Snip",
              buffer   = "󰓩 Buf",
              path     = "󰝰 Path",
            })[entry.source.name] or ""
            return item
          end,
        },

        mapping = cmp.mapping.preset.insert({
          ["<Tab>"]     = cmp.mapping.confirm({ select = true }),
          ["<CR>"]      = cmp.mapping.confirm({ select = false }),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"]     = cmp.mapping.abort(),
          ["<C-d>"]     = cmp.mapping.scroll_docs(4),
          ["<C-u>"]     = cmp.mapping.scroll_docs(-4),
          ["<C-n>"]     = cmp.mapping.select_next_item(),
          ["<C-p>"]     = cmp.mapping.select_prev_item(),
        }),

        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip", keyword_length = 2 },
        }, {
          { name = "buffer",  keyword_length = 3 },
          { name = "path" },
        }),

        experimental = { ghost_text = true },
      })

      -- 命令行补全
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline", keyword_length = 2 } }),
      })
      cmp.setup.cmdline({ "/", "?" }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = { { name = "buffer", keyword_length = 2 } },
      })
    end,
  },

  -- ── 格式化 ────────────────────────────────────────────────
  {
    "stevearc/conform.nvim",
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true }) end, desc = "Format" },
    },
    opts = {
      formatters_by_ft = {
        c      = { "clang_format" },
        cpp    = { "clang_format" },
        lua    = { "stylua" },
        python = { "black" },
        sh     = { "shfmt" },
      },
    },
  },

  -- ── Peek 导航 ─────────────────────────────────────────────
  {
    "dnlhc/glance.nvim",
    keys = {
      { "gd", "<cmd>Glance definitions<CR>",      desc = "Peek definition" },
      { "gr", "<cmd>Glance references<CR>",       desc = "Peek references" },
      { "gi", "<cmd>Glance implementations<CR>",  desc = "Peek implementations" },
      { "gt", "<cmd>Glance type_definitions<CR>", desc = "Peek type definition" },
    },
    opts = {},
  },

  -- ── 符号大纲 ──────────────────────────────────────────────
  {
    "stevearc/aerial.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = { { "<leader>o", "<cmd>AerialToggle<CR>", desc = "Symbol outline" } },
    opts = { backends = { "lsp", "treesitter" }, layout = { default_direction = "right", min_width = 30 } },
  },

  -- ── 诊断列表 ──────────────────────────────────────────────
  {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>",              desc = "Diagnostics" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer diagnostics" },
    },
    opts = {},
  },

  -- ── Git ───────────────────────────────────────────────────
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs = { add = { text = "▎" }, change = { text = "▎" }, delete = { text = "" } },
      on_attach = function(buf)
        local gs = package.loaded.gitsigns
        local m = function(l, r, d) vim.keymap.set("n", l, r, { buffer = buf, desc = d }) end
        m("]c",          gs.next_hunk,    "Next git hunk")
        m("[c",          gs.prev_hunk,    "Prev git hunk")
        m("<leader>gb",  gs.blame_line,   "Git blame")
        m("<leader>gp",  gs.preview_hunk, "Preview hunk")
        m("<leader>gs",  gs.stage_hunk,   "Stage hunk")
        m("<leader>gr",  gs.reset_hunk,   "Reset hunk")
      end,
    },
  },

  -- ── 状态栏 ────────────────────────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local function diag_status()
        local e = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
        local w = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
        local parts = {}
        if e > 0 then table.insert(parts, " " .. e) end
        if w > 0 then table.insert(parts, " " .. w) end
        return table.concat(parts, " ")
      end
      local function progress_status()
        return vim.ui.progress_status and vim.ui.progress_status() or ""
      end
      require("lualine").setup({
        options  = { theme = "tokyonight", globalstatus = true },
        sections = {
          lualine_b = { "branch", "diff" },
          lualine_c = { { "filename", path = 1 }, { progress_status, color = { fg = "#7dcfff" } } },
          lualine_x = { diag_status, "encoding", "filetype" },
        },
      })
    end,
  },

  -- ── 进度浮窗 ──────────────────────────────────────────────
  {
    "j-hui/fidget.nvim",
    opts = {
      progress = { display = { render_limit = 8, done_ttl = 3, done_icon = "✓" } },
      notification = { window = { winblend = 0, border = "none", max_width = 60 } },
    },
  },

  -- ── 缩进参考线 ────────────────────────────────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = { indent = { char = "│" }, scope = { enabled = true, show_start = false } },
  },

  -- ── 括号配对着色 ──────────────────────────────────────────
  { "HiPhish/rainbow-delimiters.nvim" },

  -- ── GitHub Copilot ────────────────────────────────────────
  {
    "zbirenbaum/copilot.lua",
    event = "InsertEnter",
    opts = {
      suggestion = {
        enabled = true, auto_trigger = true,
        keymap = { accept = "<M-l>", next = "<M-]>", prev = "<M-[>", dismiss = "<C-]>" },
      },
      panel = { enabled = false },
    },
  },

  -- ── CMake ─────────────────────────────────────────────────
  {
    "Civitasv/cmake-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = { "cmake", "c", "cpp" },
    keys = {
      { "<leader>mg", "<cmd>CMakeGenerate<CR>",           desc = "CMake generate" },
      { "<leader>mb", "<cmd>CMakeBuild<CR>",              desc = "CMake build" },
      { "<leader>mr", "<cmd>CMakeRun<CR>",                desc = "CMake run" },
      { "<leader>md", "<cmd>CMakeDebug<CR>",              desc = "CMake debug" },
      { "<leader>mt", "<cmd>CMakeSelectBuildTarget<CR>",  desc = "CMake select target" },
      { "<leader>ms", "<cmd>CMakeSelectBuildType<CR>",    desc = "CMake build type" },
      { "<leader>mx", "<cmd>CMakeClean<CR>",              desc = "CMake clean" },
      { "<leader>mo", "<cmd>CMakeOpenExecutor<CR>",       desc = "CMake open output" },
      { "<leader>mq", "<cmd>CMakeQuickStart<CR>",         desc = "CMake Quick Start" },
    },
    config = function()
      require("cmake-tools").setup({
        cmake_command          = "cmake",
        cmake_build_directory  = "build/${variant:buildType}",
        cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON" },
        cmake_build_options    = { "-j24" },
        cmake_console_size     = 12,
        cmake_show_console     = "always",
        cmake_executor = { name = "terminal", opts = { split_direction = "horizontal", split_size = 12 } },
        cmake_runner   = { name = "terminal", opts = { split_direction = "horizontal", split_size = 12 } },
      })
    end,
  },

  -- ── 通知（替换默认 vim.notify）────────────────────────────
  {
    "rcarriga/nvim-notify",
    opts = {
      render        = "compact",
      stages        = "fade",
      timeout       = 3000,
      max_width     = 50,
      top_down      = true,
      background_colour = "#1e222a",
    },
    config = function(_, opts)
      require("notify").setup(opts)
      vim.notify = require("notify")
    end,
  },

  -- ── noice.nvim（美化 hover / cmdline / 通知）──────────────
  {
    "folke/noice.nvim",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    opts = {
      cmdline = {
        enabled = true,
        view    = "cmdline_popup",
        format  = {
          cmdline     = { icon = "  " },
          search_down = { icon = "  " },
          search_up   = { icon = "  " },
          filter      = { icon = "  " },
          lua         = { icon = "  " },
          help        = { icon = "󰋖  " },
        },
      },
      messages = { enabled = true },
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"]               = true,
          ["cmp.entry.get_documentation"]                 = true,
        },
        hover     = { enabled = true, silent = true },
        signature = { enabled = true },
      },
      presets = {
        lsp_doc_border      = true,  -- hover 圆角边框
        long_message_to_split = true,
      },
      routes = {
        -- 屏蔽 "written" 写文件消息
        { filter = { event = "msg_show", kind = "", find = "written" }, opts = { skip = true } },
        -- 屏蔽过长的搜索计数
        { filter = { event = "msg_show", kind = "search_count" }, opts = { skip = true } },
      },
    },
  },

  -- ── 标签栏 ────────────────────────────────────────────────
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode               = "buffers",
        separator_style    = "slant",
        diagnostics        = "nvim_lsp",
        diagnostics_indicator = function(count, level)
          local icon = level:match("error") and " " or " "
          return " " .. icon .. count
        end,
        show_buffer_close_icons = true,
        show_close_icon    = false,
        always_show_bufferline = true,
        offsets = {
          { filetype = "neo-tree", text = "  Explorer", text_align = "left", separator = true },
        },
      },
    },
  },

  -- ── 快捷键提示 ────────────────────────────────────────────
  { "folke/which-key.nvim", event = "VeryLazy", opts = {} },

}, {
  ui      = { border = "rounded" },
  checker = { enabled = false },
})

-- ── LSP 配置 ──────────────────────────────────────────────────
-- lazy.setup 同步完成后直接配置，避免 LazyDone 晚于 FileType 的时序问题
local caps = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--completion-style=detailed",
    "--header-insertion=never",
    "--header-insertion-decorators",
    "--function-arg-placeholders=false",
    "--log=error",
    "--pch-storage=memory",
  },
  filetypes    = { "c", "cpp", "objc", "objcpp" },
  root_markers = { "compile_commands.json", ".clangd", "CMakeLists.txt", ".git" },
  capabilities = caps,
})

vim.lsp.config("lua_ls", {
  cmd          = { "lua-language-server" },
  filetypes    = { "lua" },
  root_markers = { ".luarc.json", ".git" },
  capabilities = caps,
  settings = {
    Lua = { runtime = { version = "LuaJIT" }, workspace = { checkThirdParty = false }, telemetry = { enable = false } },
  },
})

vim.lsp.config("pyright", {
  cmd          = { "pyright-langserver", "--stdio" },
  filetypes    = { "python" },
  root_markers = { "pyproject.toml", "setup.py", ".git" },
  capabilities = caps,
})

vim.lsp.config("bashls", {
  cmd          = { "bash-language-server", "start" },
  filetypes    = { "sh", "bash" },
  root_markers = { ".git" },
  capabilities = caps,
})

vim.lsp.enable({ "clangd", "lua_ls", "pyright", "bashls" })


-- ── LspAttach ────────────────────────────────────────────────
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then return end
    local buf = args.buf
    local m = function(l, r, d) vim.keymap.set("n", l, r, { buffer = buf, silent = true, desc = d }) end

    m("K",          vim.lsp.buf.hover,       "Hover doc")
    m("gD",         vim.lsp.buf.declaration, "Go to declaration")
    m("<leader>rn", vim.lsp.buf.rename,      "Rename symbol")
    m("<leader>ca", vim.lsp.buf.code_action, "Code action")
    m("<leader>ih", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
    end, "Toggle inlay hints")

    if client.supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = buf })
    end
  end,
})

-- ── 补全窗口高亮 ─────────────────────────────────────────────
vim.api.nvim_set_hl(0, "CmpPmenu",       { bg = "#1a1d27" })
vim.api.nvim_set_hl(0, "CmpSel",         { bg = "#2a2d3e", bold = true })
vim.api.nvim_set_hl(0, "CmpDoc",         { bg = "#1a1d27" })
vim.api.nvim_set_hl(0, "CmpDocBorder",   { fg = "#3b4261" })
vim.api.nvim_set_hl(0, "CmpBorder",      { fg = "#3b4261" })

-- 每种补全 kind 的图标颜色（NvChad 风格）
local kind_colors = {
  Text          = "#9cdcfe", Method        = "#dcdcaa",
  Function      = "#dcdcaa", Constructor   = "#4ec9b0",
  Field         = "#9cdcfe", Variable      = "#9cdcfe",
  Class         = "#4ec9b0", Interface     = "#4ec9b0",
  Module        = "#c586c0", Property      = "#9cdcfe",
  Unit          = "#b5cea8", Value         = "#b5cea8",
  Enum          = "#b5cea8", Keyword       = "#c586c0",
  Snippet       = "#f1fa8c", Color         = "#ff79c6",
  File          = "#7ec7a2", Reference     = "#9cdcfe",
  Folder        = "#e5c07b", EnumMember    = "#b5cea8",
  Constant      = "#4fc1ff", Struct        = "#4ec9b0",
  Event         = "#dcdcaa", Operator      = "#c586c0",
  TypeParameter = "#4ec9b0",
}
for kind, color in pairs(kind_colors) do
  vim.api.nvim_set_hl(0, "CmpItemKind" .. kind, { fg = color })
end

-- ── 诊断样式 ─────────────────────────────────────────────────
vim.diagnostic.config({
  virtual_text     = { prefix = "●", source = "if_many" },
  signs            = true,
  underline        = true,
  update_in_insert = false,
  severity_sort    = true,
  float            = { border = "rounded", source = true },
})

-- ── 快捷键 ───────────────────────────────────────────────────
local map = function(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

map("n", "[d",         function() vim.diagnostic.goto_prev({ float = true }) end, "Prev diagnostic")
map("n", "]d",         function() vim.diagnostic.goto_next({ float = true }) end, "Next diagnostic")
map("n", "<leader>dl", vim.diagnostic.open_float,  "Diagnostic float")
map("n", "<S-h>",      "<cmd>BufferLineCyclePrev<CR>",  "Prev buffer")
map("n", "<S-l>",      "<cmd>BufferLineCycleNext<CR>",  "Next buffer")
map("n", "<leader>q",  "<cmd>bdelete<CR>",              "Close buffer")
for i = 1, 9 do
  map("n", "<leader>" .. i, "<cmd>BufferLineGoToBuffer " .. i .. "<CR>", "Go to buffer " .. i)
end
map("n", "<leader>sv", "<cmd>vsplit<CR>",           "Split vertical")
map("n", "<leader>sh", "<cmd>split<CR>",            "Split horizontal")
map("n", "<C-h>",      "<C-w>h",                   "Window left")
map("n", "<C-l>",      "<C-w>l",                   "Window right")
map("n", "<C-j>",      "<C-w>j",                   "Window down")
map("n", "<C-k>",      "<C-w>k",                   "Window up")
map("n", "<leader>w",  "<cmd>w<CR>",               "Save")
map("n", "<leader>Q",  "<cmd>q<CR>",               "Quit vim")

-- ── 复制路径（≈ VSCode Copy Path / Copy Relative Path）───────
local function yank_path(modifier, label)
  local path = vim.fn.expand(modifier)
  vim.fn.setreg("+", path)
  vim.notify(label .. ": " .. path, vim.log.levels.INFO, { title = "Copied" })
end
map("n", "<leader>ya", function() yank_path("%:p",      "Abs path")  end, "Copy absolute path")
map("n", "<leader>yr", function() yank_path("%:~:.",    "Rel path")  end, "Copy relative path")
map("n", "<leader>yn", function() yank_path("%:t",      "Filename")  end, "Copy filename")

-- ── CMake Quick Start ─────────────────────────────────────────
vim.api.nvim_create_user_command("CMakeQuickStart", function()
  local name = vim.fn.input("Project name: ")
  if name == "" then return end
  local lang = vim.fn.input("Language [cpp/c]: ", "cpp")
  if lang ~= "c" and lang ~= "cpp" then lang = "cpp" end
  local parent = vim.fn.input("Create in: ", vim.fn.getcwd() .. "/", "dir")
  if parent == "" then return end

  local dir = parent .. name
  vim.fn.mkdir(dir .. "/src", "p")

  local std = lang == "c" and "CMAKE_C_STANDARD 11" or "CMAKE_CXX_STANDARD 17"
  local f = io.open(dir .. "/CMakeLists.txt", "w")
  f:write(string.format(
    "cmake_minimum_required(VERSION 3.20)\nproject(%s)\n\nset(%s)\nset(CMAKE_EXPORT_COMPILE_COMMANDS ON)\n\nadd_executable(%s src/main.%s)\n",
    name, std, name, lang))
  f:close()

  local main = lang == "c"
    and '#include <stdio.h>\n\nint main(void) {\n    printf("Hello, %s!\\n");\n    return 0;\n}\n'
    or  '#include <iostream>\n\nint main() {\n    std::cout << "Hello, %s!" << std::endl;\n    return 0;\n}\n'
  f = io.open(dir .. "/src/main." .. lang, "w")
  f:write(string.format(main, name))
  f:close()

  f = io.open(dir .. "/.gitignore", "w")
  f:write("build/\n")
  f:close()

  vim.cmd("cd " .. dir)
  vim.cmd("edit src/main." .. lang)
  vim.notify("✓ " .. name .. " created", vim.log.levels.INFO)
end, { desc = "CMake Quick Start" })
