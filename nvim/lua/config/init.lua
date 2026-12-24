vim.loader.enable()

vim.g.mapleader = " "

-- Load the colorscheme first: it sets termguicolors, which bufferline reads
-- when it loads.
require("config.colorscheme")

require("config.buffer")
require("config.dashboard")
require("config.explorer")
require("config.finder")
require("config.git")
require("config.navigation")
require("config.options")
require("config.register")
require("config.status")
require("config.syntax")
require("config.whichkey")
require("config.whitespace")
require("config.window")
