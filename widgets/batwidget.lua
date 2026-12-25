-- Battery widget with low-battery naughty notifications.
-- Ported from the old vicious-based batwidget (the broken suspend() call
-- and /home/j/test.txt debug leftover are gone).

local gears = require("gears")
local wibox = require("wibox")
local awful = require("awful")
local naughty = require("naughty")
local beautiful = require("beautiful")
local showhide = require("widgets/showhide")

local widget = wibox.widget.textbox()

-- Find the first battery in /sys/class/power_supply
local battery
for name in io.popen("ls -d /sys/class/power_supply/BAT* 2>/dev/null"):lines() do
    battery = name
    break
end

local notified = {}

local function read(file)
    if not battery then return nil end
    local f = io.open(battery .. "/" .. file, "r")
    if not f then return nil end
    local value = f:read("*l")
    f:close()
    return value
end

local function update()
    if not showhide.visible then
        widget:set_markup("")
        return
    end
    if not battery then
        widget:set_markup('<span color="' .. (beautiful.widget and beautiful.widget.white or "#aaaaaa") .. '">no bat</span>')
        return
    end

    local capacity = tonumber(read("capacity"))
    local status = read("status")
    if not capacity then return end

    local color
    local text

    if status == "Full" or capacity >= 98 then
        -- battery is full
        color = beautiful.widget and beautiful.widget.lightgreen or "lightgreen"
        text = "ॐ"
        notified = {}
    elseif status == "Charging" then
        color = beautiful.widget and beautiful.widget.green or "green"
        text = "+" .. capacity .. "%"
        notified = {}
    else
        text = capacity .. "%"
        if capacity <= 20 then
            color = beautiful.widget and beautiful.widget.red or "red"
        elseif capacity <= 50 then
            color = beautiful.widget and beautiful.widget.yellow or "yellow"
        else
            color = beautiful.widget and beautiful.widget.lightgreen or "lightgreen"
        end
        -- notify on the way down
        for _, level in ipairs({ 15, 10, 5 }) do
            if capacity <= level and not notified[level] then
                notified[level] = true
                naughty.notify {
                    title = "Battery low",
                    text = capacity .. "% remaining",
                    preset = naughty.config.presets.critical or nil,
                }
            end
        end
    end

    widget:set_markup('<span color="' .. color .. '">bat:</span> ' .. text)
end

showhide.connect(update)

gears.timer {
    timeout = 10,
    call_now = true,
    autostart = true,
    callback = update,
}

return widget