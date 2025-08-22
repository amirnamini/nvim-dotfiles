local mason = require("mason")
local mason_lspconfig = require("mason-lspconfig")
local lspconfig = require("lspconfig")

mason.setup()

mason_lspconfig.setup {
    ensure_installed = {
        "lua_ls",
        "pyright",
        "gopls",
    },
}

-- گرفتن سرورهای نصب شده از mason-lspconfig
local servers = mason_lspconfig.get_installed_servers()

for _, server_name in ipairs(servers) do
    lspconfig[server_name].setup({})
end

-- تنظیم خاص برای Lua
lspconfig.lua_ls.setup {
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } },
        },
    },
}
