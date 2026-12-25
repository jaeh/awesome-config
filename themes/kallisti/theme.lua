---------------------------
-- Kallisti awesome theme --
-- (ported from the old fedora-config; PIXELADE font removed,
--  default font used, paths adapted for Debian + awesome 4.3)
---------------------------

local gears = require("gears")

local theme = {}
local conf_dir = gears.filesystem.get_configuration_dir()

theme.font          = "sans 8"

theme.bg_normal     = '#000000'
theme.bg_focus      = '#111111'
theme.bg_urgent     = '#ff0000'
theme.bg_minimize   = '#222222'

theme.fg_normal     = '#aaaaaa'
theme.fg_focus      = '#ffffff'
theme.fg_urgent     = '#ffffff'
theme.fg_minimize   = '#ffffff'

-- No window decorations: borders off; titlebars disabled via the rules
theme.border_width  = 1
theme.border_normal = '#000000'
theme.border_focus  = '#535d6c'
theme.border_marked = '#91231c'

-- Colors used by the system widgets (cpu/mem/therm/bat/volume)
theme.widget = {}
theme.widget.white = "#AAAAAA"
theme.widget.lightgreen = "lightgreen"
theme.widget.green = "green"
theme.widget.yellow = "#FFF123"
theme.widget.red = "red"

-- The wallpaper is set from rc.lua via gears.wallpaper.maximized()
theme.wallpaper = conf_dir .. "themes/kallisti/background.png"

-- Display the taglist squares
theme.taglist_squares_sel   = conf_dir .. "themes/kallisti/taglist/squarefw.png"
theme.taglist_squares_unsel = conf_dir .. "themes/kallisti/taglist/squarew.png"

theme.tasklist_floating_icon = conf_dir .. "themes/kallisti/tasklist/floatingw.png"

-- Variables set for theming the menu:
-- menu_[bg|fg]_[normal|focus]
-- menu_[border_color|border_width]
theme.menu_submenu_icon = conf_dir .. "themes/kallisti/submenu.png"
theme.menu_height = 20
theme.menu_width  = 150

-- Titlebar icons
theme.titlebar_close_button_normal = conf_dir .. "themes/kallisti/titlebar/close_normal.png"
theme.titlebar_close_button_focus  = conf_dir .. "themes/kallisti/titlebar/close_focus.png"

theme.titlebar_ontop_button_normal_inactive = conf_dir .. "themes/kallisti/titlebar/ontop_normal_inactive.png"
theme.titlebar_ontop_button_focus_inactive  = conf_dir .. "themes/kallisti/titlebar/ontop_focus_inactive.png"
theme.titlebar_ontop_button_normal_active = conf_dir .. "themes/kallisti/titlebar/ontop_normal_active.png"
theme.titlebar_ontop_button_focus_active  = conf_dir .. "themes/kallisti/titlebar/ontop_focus_active.png"

theme.titlebar_sticky_button_normal_inactive = conf_dir .. "themes/kallisti/titlebar/sticky_normal_inactive.png"
theme.titlebar_sticky_button_focus_inactive  = conf_dir .. "themes/kallisti/titlebar/sticky_focus_inactive.png"
theme.titlebar_sticky_button_normal_active = conf_dir .. "themes/kallisti/titlebar/sticky_normal_active.png"
theme.titlebar_sticky_button_focus_active  = conf_dir .. "themes/kallisti/titlebar/sticky_focus_active.png"

theme.titlebar_floating_button_normal_inactive = conf_dir .. "themes/kallisti/titlebar/floating_normal_inactive.png"
theme.titlebar_floating_button_focus_inactive  = conf_dir .. "themes/kallisti/titlebar/floating_focus_inactive.png"
theme.titlebar_floating_button_normal_active = conf_dir .. "themes/kallisti/titlebar/floating_normal_active.png"
theme.titlebar_floating_button_focus_active  = conf_dir .. "themes/kallisti/titlebar/floating_focus_active.png"

theme.titlebar_maximized_button_normal_inactive = conf_dir .. "themes/kallisti/titlebar/maximized_normal_inactive.png"
theme.titlebar_maximized_button_focus_inactive  = conf_dir .. "themes/kallisti/titlebar/maximized_focus_inactive.png"
theme.titlebar_maximized_button_normal_active = conf_dir .. "themes/kallisti/titlebar/maximized_normal_active.png"
theme.titlebar_maximized_button_focus_active  = conf_dir .. "themes/kallisti/titlebar/maximized_focus_active.png"

-- Layout icons
theme.layout_fairh = conf_dir .. "themes/kallisti/layouts/fairhw.png"
theme.layout_fairv = conf_dir .. "themes/kallisti/layouts/fairvw.png"
theme.layout_floating  = conf_dir .. "themes/kallisti/layouts/floatingw.png"
theme.layout_magnifier = conf_dir .. "themes/kallisti/layouts/magnifierw.png"
theme.layout_max = conf_dir .. "themes/kallisti/layouts/maxw.png"
theme.layout_fullscreen = conf_dir .. "themes/kallisti/layouts/fullscreenw.png"
theme.layout_tilebottom = conf_dir .. "themes/kallisti/layouts/tilebottomw.png"
theme.layout_tileleft   = conf_dir .. "themes/kallisti/layouts/tileleftw.png"
theme.layout_tile = conf_dir .. "themes/kallisti/layouts/tilew.png"
theme.layout_tiletop = conf_dir .. "themes/kallisti/layouts/tiletopw.png"
theme.layout_spiral  = conf_dir .. "themes/kallisti/layouts/spiralw.png"
theme.layout_dwindle = conf_dir .. "themes/kallisti/layouts/dwindlew.png"

theme.awesome_icon = conf_dir .. "themes/kallisti/logo.png"

return theme