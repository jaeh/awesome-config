-- Shared show/hide state for the system widgets (cpu, mem, therm, bat).
-- Replaces the old vicious.showhide hack. Widgets register a refresh
-- callback; toggling calls it immediately so the bar reacts at once.

local gears = require("gears")
local wibox = require("wibox")
local awful = require("awful")
local beautiful = require("beautiful")

local showhide = { visible = false }

local callbacks = {}

--- Register a function to be called when the visibility changes.
function showhide.connect(fn)
    callbacks[#callbacks + 1] = fn
end

function showhide.toggle()
    showhide.visible = not showhide.visible
    for _, fn in ipairs(callbacks) do
        fn()
    end
    showhide.widget:set_markup(showhide.visible
        and '<span color="' .. (beautiful.fg_normal or "#aaaaaa") .. '">less</span>'
        or '<span color="' .. (beautiful.fg_normal or "#aaaaaa") .. '">more</span>')
end

-- Clickable "more"/"less" toggle widget for the wibar
showhide.widget = wibox.widget.textbox()
showhide.widget:buttons(gears.table.join(
    awful.button({}, 1, function() showhide.toggle() end)
))

--- A " | " divider that hides together with the widgets.
--- Call per screen/wibar instance; widgets cannot be shared.
function showhide.sep()
    local w = wibox.widget.textbox()
    w:set_markup(showhide.visible and " | " or "")
    showhide.connect(function()
        w:set_markup(showhide.visible and " | " or "")
    end)
    return w
end
-- initialize label (widgets start hidden; click "more" or Mod4+F12 to show)
showhide.widget:set_markup('<span color="' .. (beautiful.fg_normal or "#aaaaaa") .. '">more</span>')

return showhide