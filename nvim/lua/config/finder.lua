require("telescope").setup({
  defaults = {
    layout_config = {
      horizontal = {
        prompt_position = "top",
      },
    },
    path_display = {
      shorten = 1,
    },
    sorting_strategy = "ascending",
  },
  pickers = {
    buffers = { path_display = { "filename_first" } },
    find_files = { path_display = { "filename_first" } },
    git_files = { path_display = { "filename_first" } },
    git_status = { path_display = { "filename_first" } },
    oldfiles = { path_display = { "filename_first" } },
  },
})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<C-p>", function()
  local inside_work_tree = vim.fn.system({ "git", "rev-parse", "--is-inside-work-tree" })

  if vim.trim(inside_work_tree) == "true" then
    builtin.git_files()
  else
    builtin.find_files()
  end
end, { desc = "Smart fuzzy finder" })

vim.keymap.set("n", "<Leader>fa", function()
  builtin.find_files({ hidden = true, file_ignore_patterns = { "^%.git/" } })
end, { desc = "Find files including hidden" })

vim.keymap.set("n", "<Leader>fb", builtin.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<Leader>ff", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<Leader>fg", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<Leader>fh", builtin.help_tags, { desc = "Find help" })
vim.keymap.set("n", "<Leader>fo", builtin.oldfiles, { desc = "Find recent files" })
vim.keymap.set("n", "<Leader>fr", builtin.resume, { desc = "Resume last find" })
vim.keymap.set({ "n", "x" }, "<Leader>fw", builtin.grep_string, { desc = "Find word or selection" })
vim.keymap.set("n", "z=", builtin.spell_suggest, { desc = "Spell suggest word" })
