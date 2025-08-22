-- init.lua

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Options for a better experience
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.scrolloff = 8
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.mouse = 'a'
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.updatetime = 250

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({

  -- Theme
  { "catppuccin/nvim", name = "catppuccin", priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        -- THE FIX: This line makes the background transparent
        transparent_background = true,
      })
      vim.cmd.colorscheme("catppuccin-mocha")
    end
  },

  -- UI Components
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },

  -- LSP & related
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },

  -- Formatter & Linter integration
  {
    "nvimtools/none-ls.nvim",
    dependencies = { "jay-babu/mason-null-ls.nvim" },
    config = function()
      local null_ls = require("null-ls")
      require("mason-null-ls").setup({
        ensure_installed = { "black", "flake8", "gofmt", "prettier" },
        automatic_installation = true,
        handlers = {},
      })
      null_ls.setup({ sources = {} })
    end,
  },

  -- Completion
  { "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer", "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip", "saadparwaiz1/cmp_luasnip", "onsails/lspkind.nvim",
    },
  },

  -- Integrated Terminal Manager
  {
    'akinsho/toggleterm.nvim', version = "*",
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<c-\>]], direction = 'float', shade_terminals = true,
      })
    end
  },

  -- Syntax highlighting
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

  -- Telescope fuzzy finder
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },

  -- File explorer
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function() require("nvim-tree").setup({}) end
  },

  -- Git integration
  { "lewis6991/gitsigns.nvim", config = true },

  -- Debugger (DAP)
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      {
        "rcarriga/nvim-dap-ui",
        dependencies = { "nvim-neotest/nvim-nio" },
        config = function()
          local dapui = require("dapui")
          dapui.setup()
          local dap = require("dap")
          dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
          dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
          dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
        end
      },
      {
        "mfussenegger/nvim-dap-python",
        ft = "python",
        config = function()
          require('dap-python').setup('python')
        end
      },
      {
        "leoluz/nvim-dap-go",
        ft = "go",
        config = function()
          require('dap-go').setup()
        end
      },
    },
    config = function()
      local dap = require('dap')
      vim.keymap.set('n', '<leader>b', dap.toggle_breakpoint)
      vim.keymap.set('n', '<leader>dc', dap.continue)
      vim.keymap.set('n', '<leader>do', dap.step_over)
      vim.keymap.set('n', '<leader>di', dap.step_into)
      vim.keymap.set('n', '<leader>du', dap.step_out)
      vim.keymap.set('n', '<leader>dr', dap.repl.open)
    end
  },
})

-- === LSP Setup ===
local on_attach = function(client, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }
  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
  vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
  vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
  vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
  vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, opts)

  if client.supports_method("textDocument/formatting") then
    vim.api.nvim_create_autocmd("BufWritePre", {
      group = vim.api.nvim_create_augroup("LspFormatting", { clear = true }),
      buffer = bufnr,
      callback = function() vim.lsp.buf.format({ bufnr = bufnr, timeout_ms = 500 }) end,
    })
  end
end

local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "pyright", "gopls", "lua_ls", "tsserver" },
  handlers = {
    function(server_name)
      local settings = {}
      if server_name == "lua_ls" then
        settings = { Lua = { diagnostics = { globals = { "vim" } } } }
      end
      lspconfig[server_name].setup({
        on_attach = on_attach, capabilities = capabilities, settings = settings,
      })
    end,
  },
})

-- === Completion Setup ===
local cmp = require("cmp")
local luasnip = require("luasnip")
local lspkind = require("lspkind")
cmp.setup({
  snippet = { expand = function(args) luasnip.lsp_expand(args.body) end },
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4), ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(), ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
      else fallback() end
    end, { "i", "s" }),
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then luasnip.jump(-1)
      else fallback() end
    end, { "i", "s" }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" }, { name = "luasnip" }, { name = "buffer" }, { name = "path" },
  }),
  formatting = {
    format = lspkind.cmp_format({
      mode = 'symbol_text', maxwidth = 50, ellipsis_char = '...',
    })
  },
})

-- === Treesitter Setup ===
require("nvim-treesitter.configs").setup({
  ensure_installed = { "lua", "python", "go", "javascript", "typescript", "html", "css" },
  highlight = { enable = true }, indent = { enable = true },
})

-- === Lualine Setup ===
require('lualine').setup { options = { theme = 'catppuccin' } }

-- === Telescope keymap ===
vim.keymap.set("n", "<leader>ff", require("telescope.builtin").find_files)
vim.keymap.set("n", "<leader>fg", require("telescope.builtin").live_grep)

-- === Nvim-tree keymap ===
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { silent = true })

-- === Toggleterm Keymaps ===
function _G.set_terminal_keymaps()
  local opts = {noremap = true}
  vim.api.nvim_buf_set_keymap(0, 't', '<esc>', [[<C-\><C-n>]], opts)
  vim.api.nvim_buf_set_keymap(0, 't', 'jk', [[<C-\><C-n>]], opts)
end
vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')
local Terminal = require('toggleterm.terminal').Terminal
local lazygit = Terminal:new({ cmd = "lazygit", hidden = true, direction = "float" })
function _lazygit_toggle() lazygit:toggle() end
local node = Terminal:new({ cmd = "node", hidden = true, direction = "float" })
function _node_toggle() node:toggle() end
vim.keymap.set("n", "<leader>t", ":ToggleTerm<CR>", { silent = true })
vim.keymap.set("n", "<leader>v", ":ToggleTerm direction=vertical<CR>", { silent = true })
vim.keymap.set("n", "<leader>h", ":ToggleTerm direction=horizontal<CR>", { silent = true })
vim.keymap.set("n", "<leader>lg", "<cmd>lua _lazygit_toggle()<CR>", {noremap = true, silent = true})
vim.keymap.set("n", "<leader>no", "<cmd>lua _node_toggle()<CR>", {noremap = true, silent = true})

