require("nvim-tree").setup({
  actions = {
    open_file = {
      quit_on_open = true,
    },
  },
  hijack_cursor = true,
  on_attach = function(buffer)
    local api = require("nvim-tree.api")

    vim.keymap.set("n", "<CR>", api.node.open.edit, { buffer = buffer })
    vim.keymap.set("n", "<Esc>", api.tree.close, { buffer = buffer })
    vim.keymap.set("n", "a", api.fs.create, { buffer = buffer })
    vim.keymap.set("n", "d", api.fs.remove, { buffer = buffer })
    vim.keymap.set("n", "r", api.fs.rename, { buffer = buffer })
    vim.keymap.set("n", "R", api.tree.reload, { buffer = buffer })
  end,
  update_cwd = true,
  update_focused_file = {
    enable = true,
  },
  view = {
    width = 50,
  },
})

vim.keymap.set("n", "<Leader>e", function()
  local api = require("nvim-tree.api")
  api.tree.find_file({ open = true })
  api.tree.focus()
end, { desc = "Show file explorer" })
