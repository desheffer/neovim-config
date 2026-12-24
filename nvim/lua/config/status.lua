require("lualine").setup({
  options = {
    component_separators = { left = "", right = "" },
    disabled_filetypes = { "NvimTree" },
    section_separators = { left = "", right = "" },
    theme = "gruvbox-material",
  },
  sections = {
    lualine_b = {
      "branch",
      {
        "diff",
        source = function()
          local status = vim.b.gitsigns_status_dict
          if status then
            return { added = status.added, modified = status.changed, removed = status.removed }
          end
        end,
      },
    },
  },
})
