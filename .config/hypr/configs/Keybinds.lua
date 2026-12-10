-- Default Keybinds
-- visit https://wiki.hypr.land/configuring/core/binds/ for more info

-- /* ---- ✴️ Variables ✴️ ---- */ --
local HOME        = os.getenv("HOME")
local mainMod     = "SUPER"
local scriptsDir  = HOME .. "/.config/hypr/scripts"
local UserScripts = HOME .. "/.config/hypr/UserScripts"

-- settings for User defaults apps - set your default terminal and file manager on this file
local defaults = require("UserConfigs.01-UserDefaults")
local term, files = defaults.term, defaults.files

local exec = hl.dsp.exec_cmd

-- hl.bind with a description (old `bindd`)
local function bind(keys, dispatcher, desc, opts)
    opts = opts or {}
    opts.description = desc
    return hl.bind(keys, dispatcher, opts)
end

local function M(keys) return mainMod .. " + " .. keys end

-- Desktop zoom (replaces `hyprctl keyword cursor:zoom_factor ...`)
local function zoom(mult)
    return function()
        local factor = tonumber(hl.get_config("cursor.zoom_factor")) or 1
        if factor < 1 then factor = 1 end
        hl.config({ cursor = { zoom_factor = math.max(1, factor * mult) } })
    end
end

---- STANDARD ----
-- Common shortcuts
bind(M("D"),      exec("pkill rofi || true && rofi -show drun -modi drun,filebrowser,run,window"), "app launcher")
bind(M("Z"),      exec("zeditor"), "zed")
bind(M("B"),      exec('xdg-open "https://"'), "open default browser")
bind(M("A"),      exec(scriptsDir .. "/OverviewToggle.sh"), "desktop overview") -- toggles quickshell or ags overview
bind(M("Return"), exec(term), "Open terminal")
bind(M("E"),      exec(files), "file manager")

-- FEATURES / EXTRAS
bind(M("H"),                  exec(scriptsDir .. "/KeyHints.sh"), "help / cheat sheet")
bind(M("ALT + R"),            exec(scriptsDir .. "/Refresh.sh"), "refresh bar and menus")
bind(M("ALT + E"),            exec(scriptsDir .. "/RofiEmoji.sh"), "emoji menu")
bind(M("S"),                  exec(scriptsDir .. "/RofiSearch.sh"), "web search")
bind(M("CTRL + S"),           exec("rofi -show window"), "window switcher")
bind(M("ALT + O"),            exec(scriptsDir .. "/ChangeBlur.sh"), "toggle blur")
bind(M("SHIFT + G"),          exec(scriptsDir .. "/GameMode.sh"), "toggle game mode")
bind(M("ALT + L"),            exec(scriptsDir .. "/ChangeLayout.sh"), "toggle master/dwindle layout")
bind(M("ALT + V"),            exec(scriptsDir .. "/ClipManager.sh"), "clipboard manager")
bind(M("CTRL + R"),           exec(scriptsDir .. "/RofiThemeSelector.sh"), "rofi theme selector")
bind(M("CTRL + SHIFT + R"),   exec("pkill rofi || true && " .. scriptsDir .. "/RofiThemeSelector-modified.sh"), "rofi theme selector (modified)")

bind(M("SHIFT + F"),  hl.dsp.window.fullscreen({ mode = "fullscreen" }), "fullscreen")
bind(M("CTRL + F"),   hl.dsp.window.fullscreen({ mode = "maximized" }), "maximize window")
bind(M("SPACE"),      hl.dsp.window.float({ action = "toggle" }), "Float current window")
bind(M("ALT + SPACE"), function() -- replaces `hyprctl dispatch workspaceopt allfloat`
    local ws = hl.get_active_workspace()
    if not ws then return end
    for _, w in ipairs(hl.get_workspace_windows(ws)) do
        hl.dispatch(hl.dsp.window.float({ window = w, action = "toggle" }))
    end
end, "Float all windows")
bind(M("SHIFT + Return"), exec(scriptsDir .. "/Dropterminal.sh " .. term), "DropDown terminal")

-- Desktop zooming or magnifier
bind(M("ALT + mouse_down"), zoom(2.0), "zoom in")
bind(M("ALT + mouse_up"),   zoom(0.5), "zoom out")

-- Waybar / Bar related
bind(M("CTRL + ALT + B"), exec("pkill -SIGUSR1 waybar"), "toggle waybar on/off")
bind(M("CTRL + B"),       exec(scriptsDir .. "/WaybarStyles.sh"), "waybar styles menu")
bind(M("ALT + B"),        exec(scriptsDir .. "/WaybarLayout.sh"), "waybar layout menu")

-- Night light toggle (Hyprsunset)
bind(M("N"), exec(scriptsDir .. "/Hyprsunset.sh toggle"), "toggle night light")

-- FEATURES / EXTRAS (UserScripts)
bind(M("SHIFT + M"),  exec(UserScripts .. "/RofiBeats.sh"), "online music")
bind(M("W"),          exec(UserScripts .. "/WallpaperSelect.sh"), "select wallpaper")
bind(M("SHIFT + W"),  exec(UserScripts .. "/WallpaperEffects.sh"), "wallpaper effects")
bind("CTRL + ALT + W", exec(UserScripts .. "/WallpaperRandom.sh"), "random wallpaper")
-- toggle opacity via a static tag; see the "KooL_opaque" rule in configs/WindowRules.lua
bind(M("CTRL + O"),   hl.dsp.window.tag({ tag = "KooL_opaque" }), "toggle active window opacity")
bind(M("SHIFT + K"),  exec(scriptsDir .. "/KeyBinds.sh"), "search keybinds")
bind(M("SHIFT + A"),  exec(scriptsDir .. "/Animations.sh"), "animations menu")
bind(M("SHIFT + O"),  exec(UserScripts .. "/ZshChangeTheme.sh"), "change oh-my-zsh theme")
bind("Alt_L + Shift_L", exec(scriptsDir .. "/SwitchKeyboardLayout.sh"), "switch keyboard layout globally", { locked = true, non_consuming = true })
bind("Shift_L + Alt_L", exec(scriptsDir .. "/Tak0-Per-Window-Switch.sh"), "switch keyboard layout per-window", { locked = true, non_consuming = true })
bind(M("ALT + C"),    exec(UserScripts .. "/RofiCalc.sh"), "calculator")

-- Move current workspaces to monitors (left right up or down)
bind(M("CTRL + F9"),  hl.dsp.workspace.move({ monitor = "l" }), "move workspace to left monitor")
bind(M("CTRL + F10"), hl.dsp.workspace.move({ monitor = "r" }), "move workspace to right monitor")
bind(M("CTRL + F11"), hl.dsp.workspace.move({ monitor = "u" }), "move workspace to up monitor")
bind(M("CTRL + F12"), hl.dsp.workspace.move({ monitor = "d" }), "move workspace to down monitor")

---- SYSTEM ----
bind("CTRL + ALT + Delete", hl.dsp.exit(), "exit Hyprland")
bind(M("Q"),          hl.dsp.window.close(), "close active window")
bind(M("SHIFT + Q"),  exec(scriptsDir .. "/KillActiveProcess.sh"), "Terminate active process")
bind("CTRL + ALT + L", exec(scriptsDir .. "/LockScreen.sh"), "lock screen")
bind("CTRL + ALT + P", exec(scriptsDir .. "/Wlogout.sh"), "powermenu")
bind(M("SHIFT + N"),  exec("swaync-client -t -sw"), "notification panel")
bind(M("SHIFT + E"),  exec(scriptsDir .. "/Kool_Quick_Settings.sh"), "Quick settings menu")

-- Master Layout
bind(M("CTRL + D"),      hl.dsp.layout("removemaster"), "remove master")
bind(M("I"),             hl.dsp.layout("addmaster"), "add master")
bind(M("CTRL + Return"), hl.dsp.layout("swapwithmaster"), "swap with master")

-- Cycle windows globally: J = next, K = previous
-- (previously bound at startup by scripts/KeybindsLayoutInit.sh via `hyprctl keyword`)
bind(M("J"), hl.dsp.window.cycle_next(), "cycle next")
bind(M("K"), hl.dsp.window.cycle_next({ next = false }), "cycle previous")

-- Dwindle Layout
bind(M("P"), hl.dsp.window.pseudo(), "toggle pseudo (dwindle)")

-- Works on either layout (Master or Dwindle)
bind(M("M"), hl.dsp.layout("splitratio 0.3"), "set split ratio 0.3")

-- Cycle windows; if floating bring to top
bind("ALT + tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, "cycle next window")

-- Special Keys / Hot Keys
bind("xf86audioraisevolume", exec(scriptsDir .. "/Volume.sh --inc"), "volume up", { repeating = true, locked = true })
bind("xf86audiolowervolume", exec(scriptsDir .. "/Volume.sh --dec"), "volume down", { repeating = true, locked = true })
bind("xf86AudioMicMute",     exec(scriptsDir .. "/Volume.sh --toggle-mic"), "toggle mic mute", { locked = true })
bind("xf86audiomute",        exec(scriptsDir .. "/Volume.sh --toggle"), "toggle mute", { locked = true })
bind("xf86Sleep",            exec("systemctl suspend"), "sleep", { locked = true })
bind("xf86Rfkill",           exec(scriptsDir .. "/AirplaneMode.sh"), "airplane mode", { locked = true })

-- media controls using keyboards
bind("xf86AudioPause",     exec(scriptsDir .. "/MediaCtrl.sh --pause"), "pause", { locked = true })
bind("xf86AudioPlay",      exec(scriptsDir .. "/MediaCtrl.sh --pause"), "play", { locked = true })
bind("xf86AudioNext",      exec(scriptsDir .. "/MediaCtrl.sh --nxt"), "next track", { locked = true })
bind("xf86AudioPrev",      exec(scriptsDir .. "/MediaCtrl.sh --prv"), "previous track", { locked = true })
bind("xf86audiostop",      exec(scriptsDir .. "/MediaCtrl.sh --stop"), "stop", { locked = true })

-- Screenshot keybindings NOTE: You may need to press Fn key as well
bind(M("Print"),              exec(scriptsDir .. "/ScreenShot.sh --now"), "screenshot now")
bind(M("SHIFT + Print"),      exec(scriptsDir .. "/ScreenShot.sh --area"), "screenshot (area)")
bind(M("CTRL + Print"),       exec(scriptsDir .. "/ScreenShot.sh --in5"), "screenshot in 5s")
bind(M("CTRL + SHIFT + Print"), exec(scriptsDir .. "/ScreenShot.sh --in10"), "screenshot in 10s")
bind("ALT + Print",           exec(scriptsDir .. "/ScreenShot.sh --active"), "screenshot active window")

-- screenshot with swappy (another screenshot tool)
bind(M("SHIFT + S"), exec(scriptsDir .. "/ScreenShot.sh --swappy"), "screenshot (swappy)")

-- Resize windows
bind(M("SHIFT + left"),  hl.dsp.window.resize({ x = -50, y = 0,   relative = true }), "resize left (-50)",  { repeating = true })
bind(M("SHIFT + right"), hl.dsp.window.resize({ x = 50,  y = 0,   relative = true }), "resize right (+50)", { repeating = true })
bind(M("SHIFT + up"),    hl.dsp.window.resize({ x = 0,   y = -50, relative = true }), "resize up (-50)",    { repeating = true })
bind(M("SHIFT + down"),  hl.dsp.window.resize({ x = 0,   y = 50,  relative = true }), "resize down (+50)",  { repeating = true })

-- Move windows / Swap windows / Move focus
for _, d in ipairs({ "left", "right", "up", "down" }) do
    bind(M("CTRL + " .. d), hl.dsp.window.move({ direction = d }), "move window " .. d)
    bind(M("ALT + " .. d),  hl.dsp.window.swap({ direction = d }), "swap window " .. d)
    bind(M(d),              hl.dsp.focus({ direction = d }), "focus " .. d)
end

-- group
bind(M("G"), hl.dsp.group.toggle(), "toggle group")

-- Navigate within a group (+ next/previous workspace on the monitor; the old config
-- bound both actions to SUPER+Tab and SUPER+SHIFT+Tab, so both still fire here)
bind(M("Tab"), function()
    hl.dispatch(hl.dsp.group.next())
    hl.dispatch(hl.dsp.focus({ workspace = "m+1" }))
end, "Change Group Forward / next workspace")
bind(M("CTRL + tab"), hl.dsp.group.next(), "change active in group")
bind(M("SHIFT + Tab"), function()
    hl.dispatch(hl.dsp.group.prev())
    hl.dispatch(hl.dsp.focus({ workspace = "m-1" }))
end, "Change Group Back / previous workspace")

-- Move window into/out of group
bind(M("CTRL + K"), hl.dsp.window.move({ into_group = "left" }), "Move left into group")
bind(M("CTRL + L"), hl.dsp.window.move({ into_group = "right" }), "Move Right into group")
bind(M("CTRL + H"), hl.dsp.window.move({ out_of_group = true }), "Move active out of group")

-- Special workspace
bind(M("SHIFT + U"), hl.dsp.window.move({ workspace = "special:special", follow = true }), "move to special workspace")
bind(M("U"),         hl.dsp.workspace.toggle_special("special"), "toggle special workspace")

-- The following mappings use the key codes to better support various keyboard layouts
-- 1 is code:10, 2 is code:11, ... 0 is code:19
for i = 1, 10 do
    local key = "code:" .. (9 + i)
    bind(M(key),              hl.dsp.focus({ workspace = i }), "workspace " .. i)
    bind(M("SHIFT + " .. key), hl.dsp.window.move({ workspace = i, follow = true }), "move to workspace " .. i)
    bind(M("CTRL + " .. key),  hl.dsp.window.move({ workspace = i, follow = false }), "move silently to workspace " .. i)
end
bind(M("SHIFT + bracketleft"),  hl.dsp.window.move({ workspace = "-1", follow = true }), "move to previous workspace")
bind(M("SHIFT + bracketright"), hl.dsp.window.move({ workspace = "+1", follow = true }), "move to next workspace")
bind(M("CTRL + bracketleft"),   hl.dsp.window.move({ workspace = "-1", follow = false }), "move silently to previous workspace")
bind(M("CTRL + bracketright"),  hl.dsp.window.move({ workspace = "+1", follow = false }), "move silently to next workspace")

-- Scroll through existing workspaces with mainMod + scroll
bind(M("mouse_down"), hl.dsp.focus({ workspace = "e+1" }), "next workspace")
bind(M("mouse_up"),   hl.dsp.focus({ workspace = "e-1" }), "previous workspace")
bind(M("period"),     hl.dsp.focus({ workspace = "e+1" }), "next workspace")
bind(M("comma"),      hl.dsp.focus({ workspace = "e-1" }), "previous workspace")

-- Move/resize windows with mainMod + LMB/RMB and dragging
bind(M("mouse:272"), hl.dsp.window.drag(),   "move window",   { mouse = true }) -- left click
bind(M("mouse:273"), hl.dsp.window.resize(), "resize window", { mouse = true }) -- right click
