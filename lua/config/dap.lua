local dap = require("dap")
local mason_dap = require("mason-nvim-dap")

mason_dap.setup({
    ensure_installed = { "python", "delve" },  -- اضافه کن دیباگرهای مورد نیازت رو
    automatic_setup = true,
})

mason_dap.setup_handlers()

