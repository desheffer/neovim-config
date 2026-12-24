-- Enable backups.
vim.opt.backup = true
local backup_directory = vim.fn.stdpath("state") .. "/backup"
vim.opt.backupdir = backup_directory .. "//"
vim.fn.mkdir(backup_directory, "p", tonumber("700", 8))

-- Enable persistent undo.
vim.opt.undofile = true

-- Use 4 spaces for indentation.
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.shiftround = true

-- Use 2 spaces for indentation for certain file types.
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "java", "lua", "nix" },
  callback = function()
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2
  end,
})

-- Ignore case unless searching with uppercase letters.
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Show line numbers.
vim.opt.number = true

-- Highlight current line number.
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

-- Draw right margin at 80 characters.
vim.opt.colorcolumn = "80"

-- Set colorcolumn dynamically if textwidth is set. BufWinEnter runs after
-- ftplugins, which can set textwidth, and OptionSet catches later changes.
local function update_colorcolumn()
  if vim.bo.textwidth > 0 then
    vim.opt_local.colorcolumn = "+1"
  else
    vim.opt_local.colorcolumn = vim.go.colorcolumn
  end
end

vim.api.nvim_create_autocmd("BufWinEnter", { callback = update_colorcolumn })
vim.api.nvim_create_autocmd("OptionSet", { pattern = "textwidth", callback = update_colorcolumn })

-- Wrap lines at the word boundary.
vim.opt.linebreak = true

-- Show wrapped line breaks.
vim.opt.showbreak = "↪"

-- Pad the cursor with 5 lines.
vim.opt.scrolloff = 5

-- Hide end-of-buffer tildes.
vim.opt.fillchars:append("eob: ")

-- Display hidden characters.
vim.opt.list = true
vim.opt.listchars:append("tab:——▷")
vim.opt.listchars:append("multispace:·")
vim.opt.listchars:append("leadmultispace: ")
vim.opt.listchars:append("trail:·")

-- Set leadmultispace dynamically based on shiftwidth. BufWinEnter runs after
-- ftplugins, which can set shiftwidth, and OptionSet catches later changes.
local function update_leadmultispace()
  local listchars = vim.opt.listchars:get()
  listchars.leadmultispace = string.rep(" ", vim.fn.shiftwidth() - 1) .. "▕"
  vim.opt_local.listchars = listchars
end

vim.api.nvim_create_autocmd("BufWinEnter", { callback = update_leadmultispace })
vim.api.nvim_create_autocmd("OptionSet", { pattern = { "shiftwidth", "tabstop" }, callback = update_leadmultispace })

-- Enable spell checking.
vim.opt.spell = true

-- Make completion mode act like Bash.
vim.opt.wildmode = "longest,list"

-- Hide redundant notification of current mode.
vim.opt.showmode = false

-- Split windows below and to the right.
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Listen on a socket named after the Herdr terminal, so that other programs can find this nvim.
if vim.env.HC_TERMINAL_ID then
  pcall(vim.fn.serverstart, vim.fn.stdpath("run") .. "/nvim-" .. vim.env.HC_TERMINAL_ID .. ".sock")
end
