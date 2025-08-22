-- space bar leader key
vim.g.mapleader = " "
-- اجرای Python با F5
vim.keymap.set("n", "<F5>", ":!python3 %<CR>", { silent = true })

-- اجرای Go با F5
-- vim.keymap.set("n", "<F5>", ":!go run %<CR>", { silent = true })

-- جستجو شبیه VS Code
vim.keymap.set("n", "<C-p>", require("telescope.builtin").find_files)
vim.keymap.set("n", "<C-f>", require("telescope.builtin").live_grep)

