# config.nu
#
# Installed by:
# version = "0.118.0"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R

# -----
# Theme
# -----

use ~/.config/nushell/nu_scripts/themes/nu-themes/tokyo-night.nu
tokyo-night set color_config

# ------------------------
# History-related Settings
# ------------------------

$env.config.history.file_format = "sqlite"
$env.config.history.path = ($nu.home-dir | path join ".local" "share" "nushell")

# ----------------------
# Miscellaneous Settings
# ----------------------

$env.config.show_banner = false
$env.config.max_last_result_size = 5MiB

# ---------------------------
# Commandline Editor Settings
# ---------------------------

$env.config.edit_mode = "vi"
$env.config.buffer_editor = ["nvim", "+call cursor({line}, {col})"]
$env.config.cursor_shape.vi_insert = "line"
$env.config.cursor_shape.vi_normal = "block"
$env.config.auto_pairs.enable = true

# --------------------
# Completions Behavior
# --------------------

$env.config.show_hints = true
$env.config.completions.algorithm = "prefix"

# --------------------
# Terminal Integration
# --------------------

$env.config.use_kitty_protocol = true

# ----------------------
# Error Display Settings
# ----------------------

$env.config.display_errors.exit_code = true

# -------------
# Table Display
# -------------

$env.config.footer_mode = "auto"
$env.config.table.trim = {methodology: "truncating", truncating_suffix: "..."}
$env.config.table.missing_value_symbol = "∅"

# ----------------
# Filesize Display
# ----------------

$env.config.filesize.unit = "binary"

# ---------------------
# Miscellaneous Display
# ---------------------

$env.config.duration_max_unit = "day"

# --------
# Starship
# --------

mkdir ($nu.data-dir | path join "vendor/autoload")
starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")

# --------
# Carapace
# --------

$env.CARAPACE_LENIENT = 1
$env.CARAPACE_BRIDGES = "bash"
carapace _carapace nushell | save --force ($nu.user-autoload-dirs | first | path join "carapace.nu")
