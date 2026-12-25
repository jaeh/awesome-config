-- Temperature widget: shows the hottest /sys/class/thermal zone.
-- Ported from the old vicious-based thermwidget (thermal_zone0 hardcode
-- replaced with a scan for the hottest zone).

local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local showhide = require("widgets/showhide")

local widget = wibox.widget.textbox()

local function temperature()
    local hottest
    for path in io.popen("ls /sys/class/thermal/thermal_zone*/temp 2>/dev/null"):lines() do
        local f = io.open(path, "r")
        if f then
            local t = f:read("*l")
            f:close()
            t = tonumber(t)
            if t and (not hottest or t > hottest) then
                hottest = t
            end
        end
    end
    if hottest then return math.floor(hottest / 1000) end
    return nil
end

local function update()
    if not showhide.visible then
        widget:set_markup("")
        return
    end
    local value = temperature()
    if not value then return end

    local color = beautiful.widget and beautiful.widget.lightgreen or "lightgreen"
    if value > 90 then
        color = beautiful.widget and beautiful.widget.red or "red"
    elseif value > 75 then
        color = beautiful.widget and beautiful.widget.yellow or "yellow"
    end

    widget:set_markup('<span color="' .. color .. '">' .. value .. '°C</span>')
end

showhide.connect(update)

gears.timer {
    timeout = 10,
    call_now = true,
    autostart = true,
    callback = update,
}

return widget