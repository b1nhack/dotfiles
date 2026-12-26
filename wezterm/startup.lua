local M = {}

local wezterm = require("wezterm") --[[@as WezTerm]]

function M.setup()
  wezterm.on("gui-startup", function(cmd)
    local _, _, window = wezterm.mux.spawn_window(cmd or {})
    window:gui_window():toggle_fullscreen()
  end)
end

return M
