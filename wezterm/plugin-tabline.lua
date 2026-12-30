local M = {}

local wezterm = require("wezterm") --[[@as WezTerm]]

local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")

function M.setup(config)
  local section_background = wezterm.color.get_builtin_schemes()[config.color_scheme].selection_bg

  tabline.setup({
    options = {
      theme = config.color_scheme,
      theme_overrides = {
        normal_mode = { b = { bg = section_background } },
        copy_mode = { b = { bg = section_background } },
        search_mode = { b = { bg = section_background } },
        tab = {
          active = { bg = section_background },
          inactive_hover = { bg = section_background },
        },
      },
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
      tabline_y = { "battery", "datetime" },
      tabline_z = { "domain" },
    },
  })

  tabline.apply_to_config(config)
end

return M
