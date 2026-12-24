vim.opt.timeoutlen = 500

local which_key = require("which-key")
which_key.setup({
  preset = "helix",
  plugins = {
    spelling = {
      enabled = false,
    },
  },
})

which_key.add({
  { "<Leader>b", group = "buffer" },
  { "<Leader>f", group = "finder", mode = { "n", "x" } },
  { "<Leader>g", group = "git" },
  { "<Leader>w", group = "window" },
})
