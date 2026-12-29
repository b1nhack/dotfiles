local M = {}

local wezterm = require("wezterm") --[[@as WezTerm]]

local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")

function M.setup(config)
  tabline.setup({
    options = {
      section_separators = { left = "", right = "" },
      component_separators = { left = "", right = "" },
      tab_separators = {
        left = "",
        right = "",
      },
    },
    sections = {
      tabline_a = { { "mode", icon = " " } },
      tabline_b = { "workspace" },
      tabline_c = { " " },
      tab_active = {
        { "parent", padding = 0 },
        "/",
        { "cwd", padding = { left = 0, right = 1 } },
        { "zoomed", padding = { left = 0, right = 0 } },
      },
      tab_inactive = {
        { "process", icons_enabled = false, padding = 0 },
      },
      tabline_x = { " " },
      tabline_y = { "cpu", "battery", "datetime" },
      tabline_z = { "domain" },
    },
  })

  tabline.apply_to_config(config)
end

return M
