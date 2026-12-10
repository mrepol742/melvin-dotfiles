-- These configs are mostly for laptops. This is addendum to Keybinds.lua

local HOME       = os.getenv("HOME")
local mainMod    = "SUPER"
local scriptsDir = HOME .. "/.config/hypr/scripts"
local exec       = hl.dsp.exec_cmd

-- for disabling Touchpad. hyprctl devices to get device name.
local Touchpad_Device = "asue1209:00-04f3:319f-touchpad"

hl.bind("xf86KbdBrightnessDown", exec(scriptsDir .. "/BrightnessKbd.sh --dec"), { repeating = true }) -- decrease keyboard brightness
hl.bind("xf86KbdBrightnessUp",   exec(scriptsDir .. "/BrightnessKbd.sh --inc"), { repeating = true }) -- increase keyboard brightness
hl.bind("xf86Launch1",           exec("rog-control-center"))  -- ASUS Armory crate button
hl.bind("xf86Launch3",           exec("asusctl led-mode -n")) -- FN+F4 Switch keyboard RGB profile
hl.bind("xf86Launch4",           exec("asusctl profile -n"))  -- FN+F5 change of fan profiles (Quite, Balance, Performance)
hl.bind("xf86MonBrightnessDown", exec(scriptsDir .. "/Brightness.sh --dec"), { repeating = true }) -- decrease monitor brightness
hl.bind("xf86MonBrightnessUp",   exec(scriptsDir .. "/Brightness.sh --inc"), { repeating = true }) -- increase monitor brightness
hl.bind("xf86TouchpadToggle",    exec(scriptsDir .. "/TouchPad.sh"))  -- disable touchpad

-- Screenshot keybindings using F6 (no PrinSrc button)
hl.bind(mainMod .. " + F6",         exec(scriptsDir .. "/ScreenShot.sh --now"))    -- screenshot
hl.bind(mainMod .. " + SHIFT + F6", exec(scriptsDir .. "/ScreenShot.sh --area"))   -- screenshot (area)
hl.bind(mainMod .. " + CTRL + F6",  exec(scriptsDir .. "/ScreenShot.sh --in5"))    -- screenshot (5 secs delay)
hl.bind(mainMod .. " + ALT + F6",   exec(scriptsDir .. "/ScreenShot.sh --in10"))   -- screenshot (10 secs delay)
hl.bind("ALT + F6",                 exec(scriptsDir .. "/ScreenShot.sh --active")) -- screenshot (active window only)

hl.device({
    name    = Touchpad_Device,
    enabled = true,
})
