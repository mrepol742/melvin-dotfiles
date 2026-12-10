-- Commands and Apps to be executed at launch (vendor defaults)
-- See https://wiki.hypr.land/configuring/core/autostart/

local HOME        = os.getenv("HOME")
local scriptsDir  = HOME .. "/.config/hypr/scripts"
local UserScripts = HOME .. "/.config/hypr/UserScripts"

local wallDIR    = HOME .. "/Pictures/wallpapers"
local SwwwRandom = UserScripts .. "/WallpaperAutoChange.sh"

local startup = {
    -- wallpaper stuff
    "awww-daemon --format xrgb",
    -- 'mpvpaper "*" -o "load-scripts=no no-audio --loop" <livewallpaper>',
    -- SwwwRandom .. " " .. wallDIR, -- random wallpaper switcher every 30 minutes

    -- Startup
    "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
    "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
    -- scripts/KeybindsLayoutInit.sh is no longer needed: SUPER+J/K are bound in configs/Keybinds.lua

    -- Drop Down terminal
    scriptsDir .. "/Dropterminal.sh kitty &",

    -- Polkit (Polkit Gnome / KDE)
    scriptsDir .. "/Polkit.sh",

    -- startup apps
    "nm-applet --indicator",
    "nm-tray",   -- For ubuntu
    "swaync",
    -- "ags",
    -- "rog-control-center",
    "waybar",
    "qs -c overview",  -- Quickshell Overview

    -- Clipboard manager
    "wl-paste --type text --watch cliphist store",
    "wl-paste --type image --watch cliphist store",

    -- Rainbow borders
    UserScripts .. "/RainbowBorders.sh",

    -- hypridle for hyprlock
    "hypridle",

    -- Resume Hyprsunset if state is "on" from previous session
    scriptsDir .. "/Hyprsunset.sh init",

    -- xdg-desktop-portal-hyprland (should be auto starting. However, you can force to start)
    -- scriptsDir .. "/PortalHyprland.sh",

    "blueman-applet",
    "gnome-keyring-daemon --start --components=pkcs11,secrets,ssh,gpg",
    "/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1",
    "easyeffects --gapplication-service",
}

hl.on("hyprland.start", function()
    for _, cmd in ipairs(startup) do
        hl.exec_cmd(cmd)
    end
end)
