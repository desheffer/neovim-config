local hop = require("hop")

hop.setup({
  keys = "arsdheioqwfpgjluyzxcvbkmtn",
})

-- Keep cursor position while moving across search matches.
vim.g["asterisk#keeppos"] = 1

-- Swap j/k and <Down>/<Up> with their g-prefixed versions, so that they
-- navigate wrapped lines.
vim.keymap.set("n", "j", [[gj]])
vim.keymap.set("n", "k", [[gk]])
vim.keymap.set("n", "gj", [[j]])
vim.keymap.set("n", "gk", [[k]])
vim.keymap.set("n", "<Down>", [[gj]])
vim.keymap.set("n", "<Up>", [[gk]])
vim.keymap.set("n", "g<Down>", [[j]])
vim.keymap.set("n", "g<Up>", [[k]])

-- Override C-d/C-u to also center vertically.
vim.keymap.set("n", "<C-d>", [[<C-d>zz]])
vim.keymap.set("n", "<C-u>", [[<C-u>zz]])

-- Override C-e/C-y to scroll 5 lines for each count.
vim.keymap.set("n", "<C-e>", function()
  vim.cmd.normal({ vim.v.count1 * 5 .. vim.keycode("<C-e>"), bang = true })
end)
vim.keymap.set("n", "<C-y>", function()
  vim.cmd.normal({ vim.v.count1 * 5 .. vim.keycode("<C-y>"), bang = true })
end)

-- Search for the word under the cursor without jumping to the next match.
vim.keymap.set("", "*", [[<Plug>(asterisk-z*)]])
vim.keymap.set("", "#", [[<Plug>(asterisk-z#)]])
vim.keymap.set("", "g*", [[<Plug>(asterisk-zg*)]])
vim.keymap.set("", "g#", [[<Plug>(asterisk-zg#)]])

vim.keymap.set({ "n", "x" }, "<Leader><Leader>", hop.hint_char1, { desc = "Hop to character" })
vim.keymap.set({ "n", "x" }, "<Leader>/", hop.hint_patterns, { desc = "Hop to pattern" })
