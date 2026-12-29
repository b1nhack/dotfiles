local M = {}

local wezterm = require("wezterm") --[[@as WezTerm]]

function M.setup()
  wezterm.on("window-config-reloaded", function(window, _)
    -- approximately identify this gui window, by using the associated mux id
    local id = tostring(window:window_id())

    -- maintain a mapping of windows that we have previously seen before in this event handler
    local seen = wezterm.GLOBAL.seen_windows or {}
    -- set a flag if we haven't seen this window before
    local is_new_window = not seen[id]

    -- now act upon the flag
    if is_new_window then
      -- and update the mapping
      seen[id] = true
      wezterm.GLOBAL.seen_windows = seen
      window:toggle_fullscreen()
    end
  end)
end

return M
