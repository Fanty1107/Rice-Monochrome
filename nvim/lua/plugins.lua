-- Bootstrap do lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Falha ao clonar lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    return
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- gitsigns
  {
    "lewis6991/gitsigns.nvim",
    opts = { signcolumn = false },
  },
  --colorSchemes
  {"kdheepak/monochrome.nvim"},
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "rebelot/kanagawa.nvim" },
  {"ficcdaf/ashen.nvim"},
  { "rose-pine/neovim", name = "rose-pine" },

  --Tsoding
  --
  { "blazkowolf/gruber-darker.nvim" },

  -- base16 (desativado no original)
  -- { "RRethy/base16-nvim" },

  -- LSP
  { "neovim/nvim-lspconfig" },

  -- C3
  {
    "ManuLinares/nvim-c3",
    config = function()
      require("c3").setup({
        lsp = {
          enable = true,          -- false para desativar o LSP
          cmd = "c3_ls",          -- https://github.com/ManuLinares/c3_ls
          version = "latest",
          compiler_path = nil,    -- caminho custom do c3c
          stdlib_path = nil,      -- caminho custom da stdlib do C3
          format_on_save = false,
          log_level = nil,        -- "error" | "warn" | "info" | "debug"
          log_path = nil,
        },
        highlighting = {
          enable_treesitter = true,
        },
      })
    end,
  },

  -- mason
  {
    "mason-org/mason.nvim",
    opts = {},
  },

  -- blink.cmp
  {
    "saghen/blink.cmp",
    version = "^1",
    opts = {
      fuzzy = { implementation = "prefer_rust_with_warning" },
      signature = { enabled = true },
      keymap = {
        preset = "default",
        ["<C-space>"] = {},
        ["<C-p>"] = {},
        ["<Tab>"] = {},
        ["<S-Tab>"] = {},
        ["<C-y>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-n>"] = { "select_and_accept" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-b>"] = { "scroll_documentation_down", "fallback" },
        ["<C-f>"] = { "scroll_documentation_up", "fallback" },
        ["<C-l>"] = { "snippet_forward", "fallback" },
        ["<C-h>"] = { "snippet_backward", "fallback" },
        ["<C-e>"] = { "hide" },
      },
      appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "normal",
      },
      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
        },
      },
      cmdline = {
        keymap = {
          preset = "inherit",
          ["<CR>"] = { "accept_and_enter", "fallback" },
        },
      },
      sources = { default = { "lsp" } },
    },
  },

  -- fuzzy picker
  {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local actions = require("fzf-lua.actions")
      require("fzf-lua").setup({
        winopts = { backdrop = 85 },
        keymap = {
          builtin = {
            ["<C-f>"] = "preview-page-down",
            ["<C-b>"] = "preview-page-up",
            ["<C-p>"] = "toggle-preview",
          },
          fzf = {
            ["ctrl-a"] = "toggle-all",
            ["ctrl-t"] = "first",
            ["ctrl-g"] = "last",
            ["ctrl-d"] = "half-page-down",
            ["ctrl-u"] = "half-page-up",
          },
        },
        actions = {
          files = {
            ["ctrl-q"] = actions.file_sel_to_qf,
            ["ctrl-n"] = actions.toggle_ignore,
            ["ctrl-h"] = actions.toggle_hidden,
            ["enter"] = actions.file_edit_or_qf,
          },
        },
      })
    end,
  },

  -- git (fugitive)
  { "tpope/vim-fugitive" },

  -- harpoon
  {
    "vieitesss/miniharp.nvim",
    opts = { show_on_autoload = true },
  },

  -- transparência
  {
    "tribela/transparent.nvim",
    opts = { auto = true },
  },

  -- treesitter (branch main, API nova)
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })
      require("nvim-treesitter").install({ "rust", "c", "zig", "cpp", "go", "python" })
    end,
  },

  -- file explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    version = "3",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
  },

  -- statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        icons_enabled = true,
        theme = "auto",
        component_separators = { left = "|", right = "|" },
        section_separators = { left = "", right = "" },
        disabled_filetypes = {
          statusline = {},
          winbar = {},
        },
        ignore_focus = {},
        always_divide_middle = true,
        always_show_tabline = true,
        globalstatus = false,
        refresh = {
          statusline = 1000,
          tabline = 1000,
          winbar = 1000,
          refresh_time = 16, -- ~60fps
          events = {
            "WinEnter",
            "BufEnter",
            "BufWritePost",
            "SessionLoadPost",
            "FileChangedShellPost",
            "VimResized",
            "Filetype",
            "CursorMoved",
            "CursorMovedI",
            "ModeChanged",
          },
        },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { "filename" },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "os.date('%H:%M')", "data", "require'lsp-status'.status()" },
        lualine_z = { "location" },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },
      tabline = {},
      winbar = {},
      inactive_winbar = {},
      extensions = {},
    },
  },

  -- focus
  {
    "nvim-focus/focus.nvim",
    opts = {
      enable = true,
      commands = true,
      autoresize = {
        enable = true,
        width = 0,
        height = 0,
        minwidth = 0,
        minheight = 0,
        focusedwindow_minwidth = 0,
        focusedwindow_minheight = 0,
        height_quickfix = 10,
        equalise_min_cols = 0,
        equalise_min_rows = 0,
      },
      split = {
        bufnew = false,
        tmux = false,
      },
      ui = {
        number = false,
        relativenumber = false,
        hybridnumber = false,
        absolutenumber_unfocussed = false,
        cursorline = true,
        cursorcolumn = false,
        colorcolumn = {
          enable = false,
          list = "+1",
        },
        signcolumn = true,
        winhighlight = false,
      },
    },
  },
})
