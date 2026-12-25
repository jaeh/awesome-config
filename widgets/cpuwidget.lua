-- CPU usage widget (percentage of total load), reads /proc/stat.
-- Ported from the old vicious-based cpuwidget.

local gears = require("gears")
local wibox = require("wibox")
local beautiful = require("beautiful")
local showhide = require("widgets/showhide")

local widget = wibox.widget.textbox()

local prev_idle, prev_total

local function usage()
    local f = io.open("/proc/stat", "r")
    if not f then return nil end
    local line = f:read("*l")
    f:close()

    local user, nice, system, idle, iowait, irq, softirq, steal =
        line:match("^cpu%s+(%d+)%s+(%d+)%s+(%d+)%s+(%d+)%s+(%d+)%s+(%d+)%s+(%d+)%s+(%d+)")
    if not user then return nil end

    idle = tonumber(idle) + tonumber(iowait)
    local total = tonumber(user) + tonumber(nice) + tonumber(system)
                  + idle + tonumber(irq) + tonumber(softirq) + tonumber(steal)

    if not prev_idle then
        prev_idle, prev_total = idle, total
        return nil
    end

    local didle, dtotal = idle - prev_idle, total - prev_total
    prev_idle, prev_total = idle, total
    if dtotal <= 0 then return nil end
    return math.floor(100 * (dtotal - didle) / dtotal)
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
    elseif value > 40 then
        color = beautiful.widget and beautiful.widget.yellow or "yellow"
    end

    widget:set_markup('<span color="' .. color .. '">cpu:</span> ' .. value .. '%')
end

showhide.connect(update)

gears.timer {
    timeout = 3,
    call_now = true,
    autostart = true,
    callback = update,
}

return widget