local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
  "███╗   ██╗ ██╗   ██╗ ██╗ ███╗   ███╗",
  "████╗  ██║ ██║   ██║ ██║ ████╗ ████║",
  "██╔██╗ ██║ ██║   ██║ ██║ ██╔████╔██║",
  "██║╚██╗██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║",
  "██║ ╚████║  ╚████╔╝  ██║ ██║ ╚═╝ ██║",
  "╚═╝  ╚═══╝   ╚═══╝   ╚═╝ ╚═╝     ╚═╝",
}

dashboard.section.footer.val = "v" .. tostring(vim.version())

dashboard.section.buttons.val = {
  dashboard.button("<Space>bn", "New"),
  dashboard.button("<Space>ff", "Files"),
  dashboard.button("<Space>fo", "Recent Files"),
  dashboard.button("<Space>fg", "Grep"),
}

for _, button in ipairs(dashboard.section.buttons.val) do
  button.opts.cursor = 0
  button.opts.width = 40
end

require("alpha").setup(dashboard.config)
