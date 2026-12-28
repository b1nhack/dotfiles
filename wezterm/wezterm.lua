local wezterm = require("wezterm") --[[@as WezTerm]]
local startup = require("startup")
local status = require("status")
local keymap = require("keymap")
local smart_splits = require("smart-splits")

---@type Config
local config = wezterm.config_builder()

-- window
config.window_content_alignment = { horizontal = "Center", vertical = "Center" }

config.window_padding = { left = 0, right = 0, top = 0, bottom = 0 }

config.window_frame = {
  font = wezterm.font_with_fallback({
    "MonaspiceNe NF",
    "Noto Sans Mono CJK SC",
  }),
}

-- tab bar
config.tab_bar_at_bottom = true
config.show_new_tab_button_in_tab_bar = false
config.show_close_tab_button_in_tabs = false
config.show_tab_index_in_tab_bar = false
config.integrated_title_button_style = "Gnome"

-- font
config.font = wezterm.font_with_fallback({
  "MonaspiceNe NF",
  "Noto Sans Mono CJK SC",
})
config.font_size = 13.0
config.line_height = 1.2

-- visual
config.color_scheme = "Tokyo Night"
config.audible_bell = "Disabled"
config.underline_position = "-2pt"

-- mouse
config.mouse_wheel_scrolls_tabs = false
config.swallow_mouse_click_on_pane_focus = true
config.swallow_mouse_click_on_window_focus = true

-- quick select
config.quick_select_alphabet = "arstqwfpzxcvneioluymdhgjbk"
config.quick_select_remove_styling = true

-- misc
config.canonicalize_pasted_newlines = "LineFeed"
config.quote_dropped_files = "Posix"
config.term = "xterm-direct"
config.enable_kitty_keyboard = true

startup.setup()
status.setup()
keymap.setup(config)
smart_splits.setup(config)

return config
