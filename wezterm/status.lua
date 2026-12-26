local M = {}

local wezterm = require("wezterm") --[[@as WezTerm]]
local keymap = require("keymap")
local utils = require("utils")

function M.setup()
  wezterm.on("update-status", function(window, pane)
    if keymap.is_visual(window, pane) then
      utils.set_visual(window)
    else
      utils.set_normal(window)
    end
  end)
end

return M
