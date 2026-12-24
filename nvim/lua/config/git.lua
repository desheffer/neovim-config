-- Always show sign column.
vim.opt.signcolumn = "yes"

require("gitsigns").setup()

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<Leader>gc", builtin.git_bcommits, { desc = "Git buffer commits" })
vim.keymap.set("n", "<Leader>gf", builtin.git_files, { desc = "Git files" })
vim.keymap.set("n", "<Leader>gs", builtin.git_status, { desc = "Git status" })
