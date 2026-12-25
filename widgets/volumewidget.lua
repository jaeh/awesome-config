-- Volume widget (Master channel via amixer) with click-to-mute.
-- Ported from the old vicious-based volumewidget; the pavucontrol toggle
-- is replaced by a direct mute toggle (pavucontrol is not installed).

local gears = require("gears")
local wibox = require("wibox")
local awful = require("awful")
local beautiful = require("beautiful")
local showhide = require("widgets/showhide")

local widget = wibox.widget.textbox()

local function update()
    if not showhide.visible then
        widget:set_markup("")
        return
    end
    awful.spawn.easy_async({ "amixer", "get", "Master" }, function(stdout)
        -- matches "Playback 32766 [50%] [on]" and "Playback 65 [81%] [-24.00dB] [on]"
        local percent = stdout:match("Playback%s+%d+%s+%[(%d+)%%")
        if not percent then return end
        percent = tonumber(percent)
        -- NB: Lua patterns have no alternation, so check on/off separately
        local muted = stdout:match("%[off%]") ~= nil

        if muted or percent == 0 then
            widget:set_markup('<span color="' ..
                (beautiful.widget and beautiful.widget.red or "red") ..
                '">-- ' .. (muted and "muted" or "0%") .. '</span>')
        else
            -- color the % reading by level, like the other widgets
            local color
            if percent > 50 then
                color = beautiful.widget and beautiful.widget.lightgreen or "lightgreen"
            elseif percent > 20 then
                color = beautiful.widget and beautiful.widget.yellow or "yellow"
            else
                color = beautiful.widget and beautiful.widget.red or "red"
            end
            widget:set_markup('<span color="' ..
                (beautiful.widget and beautiful.widget.white or "#aaaaaa") ..
                '">vol:</span> <span color="' .. color .. '">' .. percent .. '% ♫</span>')
        end
    end)
end

widget.toggle_mute = function()
    awful.spawn({ "amixer", "set", "Master", "toggle" }, false)
    gears.timer { timeout = 0.2, single_shot = true, autostart = true, callback = update }
end

widget.update = update

showhide.connect(update)

widget:buttons(gears.table.join(
    awful.button({}, 1, function() widget.toggle_mute() end)
))

gears.timer {
    timeout = 3,
    call_now = true,
    autostart = true,
    callback = update,
}

return widget