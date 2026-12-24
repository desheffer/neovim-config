require("treesitter-context").setup({
  multiline_threshold = 1,
})

-- Enable highlighting for every file type that has a parser.
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- Expand and shrink the selection by syntax node.
vim.keymap.set("x", ".", "an", { remap = true })
vim.keymap.set("x", ",", "in", { remap = true })
