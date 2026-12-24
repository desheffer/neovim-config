-- Swap p and P in visual mode, so that p keeps the register value.
vim.keymap.set("x", "p", [[P]])
vim.keymap.set("x", "P", [[p]])

vim.keymap.set("n", "<Leader>p", [["+p]], { desc = "Paste from system clipboard" })
vim.keymap.set("x", "<Leader>p", [["+P]], { desc = "Paste from system clipboard" })
vim.keymap.set("n", "<Leader>P", [["*p]], { desc = "Paste from primary selection" })
vim.keymap.set("x", "<Leader>P", [["*P]], { desc = "Paste from primary selection" })
vim.keymap.set("x", "<Leader>y", [["+y]], { desc = "Copy to system clipboard" })
vim.keymap.set("x", "<Leader>Y", [["*y]], { desc = "Copy to primary selection" })
