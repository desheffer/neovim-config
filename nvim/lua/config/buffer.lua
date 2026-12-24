local placeholder_filetype = "placeholder"

-- List the windows of the current tab page, without floating windows.
local function tiled_windows()
  return vim.tbl_filter(function(window)
    return vim.api.nvim_win_get_config(window).relative == ""
  end, vim.api.nvim_tabpage_list_wins(0))
end

-- Move to the next buffer for a direction of 1, or the previous buffer for -1.
local function buffer_cycle(direction)
  -- Avoid getting stuck on an unlisted buffer in the only window.
  if not vim.bo.buflisted and #tiled_windows() <= 1 then
    if direction > 0 then
      pcall(vim.cmd, "bnext")
    else
      pcall(vim.cmd, "bprev")
    end
    return
  end

  require("bufferline").cycle(direction)
end

-- Delete the current buffer and swap in another buffer to preserve the window
-- layout. If the buffer is unlisted and is not in the only window, then close
-- its window first (which mirrors how unlisted buffers are typically created
-- in new windows). Do nothing on the placeholder buffer.
local function buffer_delete()
  local current_buffer = vim.api.nvim_get_current_buf()

  if vim.bo[current_buffer].filetype == placeholder_filetype then
    return
  end

  local listed_buffers = vim.tbl_filter(function(buffer)
    return vim.bo[buffer].buflisted
  end, vim.api.nvim_list_bufs())

  -- If the buffer is unlisted (e.g., help, quickfix, tree) and is acting
  -- like a sidebar, then close its window before deleting the buffer.
  if not vim.bo[current_buffer].buflisted and #tiled_windows() > 1 then
    vim.api.nvim_win_close(0, {})
  end

  -- Find a replacement buffer: the listed buffer to the left, or to the right
  -- for the first buffer. For an unlisted buffer, use the last listed buffer.
  local replacement_buffer = listed_buffers[#listed_buffers]
  for index, buffer in ipairs(listed_buffers) do
    if buffer == current_buffer then
      if index == 1 then
        replacement_buffer = listed_buffers[2]
      else
        replacement_buffer = listed_buffers[index - 1]
      end
      break
    end
  end

  -- If no other listed buffer exists and a window still shows the buffer,
  -- then create an empty one.
  local windows = vim.fn.win_findbuf(current_buffer)
  if replacement_buffer == nil and #windows > 0 then
    replacement_buffer = vim.api.nvim_create_buf(false, false)
    vim.bo[replacement_buffer].filetype = placeholder_filetype
    vim.bo[replacement_buffer].modifiable = false
  end

  for _, window in ipairs(windows) do
    vim.api.nvim_win_set_buf(window, replacement_buffer)
  end

  -- Delete the buffer with confirmation for any unsaved changes.
  local success = pcall(vim.cmd, string.format([[confirm bdelete %d]], current_buffer))

  -- If deletion failed (e.g., the buffer had unsaved changes) then show it
  -- again in its windows.
  if not success and vim.api.nvim_buf_is_valid(current_buffer) then
    for _, window in ipairs(windows) do
      vim.api.nvim_win_set_buf(window, current_buffer)
    end
  end
end

-- Delete all listed buffers except the current one. Buffers with unsaved
-- changes stay open.
local function buffer_delete_others()
  local current_buffer = vim.api.nvim_get_current_buf()

  for _, buffer in ipairs(vim.api.nvim_list_bufs()) do
    if buffer ~= current_buffer and vim.bo[buffer].buflisted then
      pcall(vim.cmd, string.format([[bdelete %d]], buffer))
    end
  end
end

require("bufferline").setup({
  options = {
    close_command = function(buffer)
      local previous_buffer = vim.api.nvim_get_current_buf()
      vim.api.nvim_set_current_buf(buffer)
      buffer_delete()
      if previous_buffer ~= buffer then
        vim.api.nvim_set_current_buf(previous_buffer)
      end
    end,
    offsets = {
      {
        filetype = "NvimTree",
        highlight = "NvimTreeNormal",
        padding = 1,
      },
    },
    show_close_icon = false,
  },
})

-- Hide quickfix and command-line window buffers in the buffer list.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  callback = function()
    vim.bo.buflisted = false
  end,
})

-- Keep the built-in <C-c> in the command-line window.
vim.api.nvim_create_autocmd("CmdwinEnter", {
  callback = function()
    vim.bo.buflisted = false
    vim.keymap.set("n", "<C-c>", "<C-c>", { buffer = true })
  end,
})

vim.keymap.set("n", "<C-PageDown>", function()
  buffer_cycle(1)
end, { desc = "Next buffer" })

vim.keymap.set("n", "<C-PageUp>", function()
  buffer_cycle(-1)
end, { desc = "Previous buffer" })

vim.keymap.set("n", "gt", function()
  buffer_cycle(1)
end, { desc = "Next buffer" })

vim.keymap.set("n", "gT", function()
  buffer_cycle(-1)
end, { desc = "Previous buffer" })

vim.keymap.set("n", "<C-s>", "<Cmd>write<CR>", { desc = "Write buffer" })
vim.keymap.set("n", "<C-c>", buffer_delete, { desc = "Delete buffer" })
vim.keymap.set("n", "<C-q>", "<Cmd>qall<CR>", { desc = "Quit Neovim" })

vim.keymap.set("n", "<Leader>bc", function()
  buffer_delete_others()
  buffer_delete()
end, { desc = "Delete all buffers" })

vim.keymap.set("n", "<Leader>bn", vim.cmd.enew, { desc = "Create a new buffer" })
vim.keymap.set("n", "<Leader>bo", buffer_delete_others, { desc = "Delete all buffers except current" })
