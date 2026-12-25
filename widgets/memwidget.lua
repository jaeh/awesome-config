-- Memory usage widget (percentage of used RAM), reads /proc/meminfo.
-- Ported from the old vicious-based memwidget.

local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local showhide = require("widgets/showhide")

local widget = wibox.widget.textbox()

local function usage()
    local f = io.open("/proc/meminfo", "r")
    if not f then return nil end
    local total, available
    for line in f:lines() do
        total = total or line:match("^MemTotal:%s+(%d+)")
        available = available or line:match("^MemAvailable:%s+(%d+)")
        if total and available then break end
    end
    f:close()
    if not (total and available) then return nil end
    total, available = tonumber(total), tonumber(available)
    if total <= 0 then return nil end
    return math.floor(100 * (total - available) / total)
end

local function update()
    if not showhide.visible then
        widget:set_markup("")
        return
    end
    local value = usage()
    if not value then return end

    local color = beautiful.widget and beautiful.widget.lightgreen or "lightgreen"
    if value > 70 then
        color = beautiful.widget and beautiful.widget.red or "red"
    elseif value > 50 then
        color = beautiful.widget and beautiful.widget.yellow or "yellow"
    end

    widget:set_markup('<span color="' .. color .. '">mem:</span> ' .. value .. '%')
end

showhide.connect(update)

gears.timer {
    timeout = 5,
    call_now = true,
    autostart = true,
    callback = update,
}

return widget