-- Remove trailing whitespace on save.
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function()
    if not vim.bo.modifiable or vim.bo.binary then
      return
    end

    local cursor_position = vim.api.nvim_win_get_cursor(0)
    vim.cmd([[%s/\s\+$//e]])
    vim.api.nvim_win_set_cursor(0, cursor_position)
  end,
})

-- Override line shift to preserve selection.
vim.keymap.set("x", "<", [[<gv]])
vim.keymap.set("x", ">", [[>gv]])
