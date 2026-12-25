# awesome_wm_config

My [awesome wm](https://awesomewm.org) config, running on Debian 13 with awesome 4.3.

## Layout

- `rc.lua` — main config (awesome 4.x API: `gears.table`, `awful.wibar`,
  `awful.screen.connect_for_each_screen`, hotkeys popup, freedesktop menu)
- `widgets/` — system bar widgets, no external deps (vicious is gone;
  they read `/proc`, `/sys` and `amixer` directly via `gears.timer`)
  - `cpuwidget`, `memwidget`, `thermwidget`, `batwidget`, `volumewidget`
  - `showhide` — shared hide/show state, the "more"/"less" bar toggle,
    and the `sep()` pipe dividers that collapse together with the widgets
- `themes/kallisti/` — theme (default font; the old PIXELADE font is gone),
  wallpapers, layout/titlebar/taglist icons

## Install

    cp -r rc.lua widgets themes ~/.config/awesome/

then reload awesome with `Mod4+Ctrl+R`.

## Usage

- `Mod4+F12` or click "more"/"less" — show/hide the system widgets
  (cpu, mem, temperature, battery, volume) in the bar; they start hidden
- Widgets are color coded: lightgreen (low/normal), yellow (mid),
  red (high load / low battery / muted)
- Battery sends naughty notifications at 15/10/5% while discharging
- Click the volume widget to mute/unmute; XF86 audio keys adjust volume
- `Mod4+p` — menubar, `Mod4+w` — main menu, `Mod4+s` — hotkeys help