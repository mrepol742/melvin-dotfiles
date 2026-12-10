-- Window Rules and Layer Rules (defaults)
-- See https://wiki.hypr.land/configuring/core/rules/window-rules/

local function rule(match, effects)
    effects.match = match
    return hl.window_rule(effects)
end

local function tag_class(regex, tag) rule({ class = regex }, { tag = "+" .. tag }) end
local function tag_title(regex, tag) rule({ title = regex }, { tag = "+" .. tag }) end

---- TAGS ----
tag_class("^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr|[Ff]irefox-bin)$", "browser")
tag_class("^([Gg]oogle-chrome(-beta|-dev|-unstable)?)$", "browser")
tag_class("^(chrome-.+-Default)$", "browser")
tag_class("^([Cc]hromium)$", "browser")
tag_class("^([Mm]icrosoft-edge(-stable|-beta|-dev|-unstable))$", "browser")
tag_class("^(Brave-browser(-beta|-dev|-unstable)?)$", "browser")
tag_class("^([Tt]horium-browser|[Cc]achy-browser)$", "browser")
tag_class("^(zen-alpha|zen)$", "browser")

tag_class("^(swaync-control-center|swaync-notification-window|swaync-client|class)$", "notif")
tag_title("^(KooL Quick Cheat Sheet)$", "KooL_Cheat")
tag_title("^(KooL Hyprland Settings)$", "KooL_Settings")
tag_class("^(nwg-displays|nwg-look)$", "KooL-Settings")

tag_class("^(Alacritty|kitty|kitty-dropterm)$", "terminal")

tag_class("^([Tt]hunderbird|org.gnome.Evolution)$", "email")
tag_class("^(eu.betterbird.Betterbird)$", "email")

tag_class("^(codium|codium-url-handler|VSCodium)$", "projects")
tag_class("^(VSCode|code|code-url-handler)$", "projects")
tag_class("^(jetbrains-.+)$", "projects")

tag_class("^(com.obsproject.Studio)$", "screenshare")

tag_class("^([Dd]iscord|[Ww]ebCord|[Vv]esktop)$", "im")
tag_class("^([Ff]erdium)$", "im")
tag_class("^([Ww]hatsapp-for-linux)$", "im")
tag_class("^(ZapZap|com.rtosta.zapzap)$", "im")
tag_class("^(org.telegram.desktop|io.github.tdesktop_x64.TDesktop)$", "im")
tag_class("^(teams-for-linux)$", "im")
tag_class("^(im.riot.Riot|Element)$", "im")

tag_class("^(gamescope)$", "games")
tag_class([[^(steam_app_\d+)$]], "games")
tag_class("^([Ss]team)$", "gamestore")
tag_title("^([Ll]utris)$", "gamestore")
tag_class("^(com.heroicgameslauncher.hgl)$", "gamestore")

tag_class("^([Tt]hunar|org.gnome.Nautilus|[Pp]cmanfm-qt)$", "file-manager")
tag_class("^(app.drey.Warp)$", "file-manager")
tag_class("^([Ww]aytrogen)$", "wallpaper")
tag_class("^([Aa]udacious)$", "multimedia")
tag_class("^([Mm]pv|vlc)$", "multimedia_video")

tag_title("^(ROG Control)$", "settings")
tag_class("^(wihotspot(-gui)?)$", "settings")
tag_class("^([Bb]aobab|org.gnome.[Bb]aobab)$", "settings")
tag_class("^(gnome-disks|wihotspot(-gui)?)$", "settings")
tag_title("(Kvantum Manager)", "settings")
tag_class("^(file-roller|org.gnome.FileRoller)$", "settings")
tag_class("^(nm-applet|nm-connection-editor|blueman-manager)$", "settings")
tag_class("^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$", "settings")
tag_class("^(qt5ct|qt6ct|[Yy]ad)$", "settings")
tag_class("(xdg-desktop-portal-gtk)", "settings")
tag_class("^(org.kde.polkit-kde-authentication-agent-1)$", "settings")
tag_class("^([Rr]ofi)$", "settings")

tag_class("^(gnome-system-monitor|org.gnome.SystemMonitor|io.missioncenter.MissionCenter)$", "viewer")
tag_class("^(evince)$", "viewer")
tag_class("^(eog|org.gnome.Loupe)$", "viewer")

---- RULES ----
rule({ tag = "multimedia_video" }, { no_blur = true, opacity = "1.0" })

-- center
rule({ tag = "KooL_Cheat" }, { center = true })
rule({ class = "([Tt]hunar)", title = "negative:(.*[Tt]hunar.*)" }, { center = true })
rule({ title = "^(ROG Control)$" }, { center = true })
rule({ tag = "KooL-Settings" }, { center = true })
rule({ title = "^(Keybindings)$" }, { center = true })
rule({ class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$" }, { center = true })
rule({ class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" }, { center = true })
rule({ class = "^([Ff]erdium)$" }, { center = true })

-- move (old: move 72% 7%)
rule({ title = "^(Picture-in-Picture)$" }, { move = { "monitor_w*0.72", "monitor_h*0.07" } })

-- idle inhibit while fullscreen
rule({ fullscreen = true }, { idle_inhibit = "fullscreen" })

-- float
rule({ tag = "KooL_Cheat" }, { float = true })
rule({ tag = "wallpaper" }, { float = true })
rule({ tag = "settings" }, { float = true })
rule({ tag = "viewer" }, { float = true })
rule({ tag = "KooL-Settings" }, { float = true })
rule({ class = "([Zz]oom|onedriver|onedriver-launcher)" }, { float = true })
rule({ class = "(org.gnome.Calculator)", title = "(Calculator)" }, { float = true })
rule({ class = "^(mpv|com.github.rafostar.Clapper)$" }, { float = true })
rule({ class = "^([Qq]alculate-gtk)$" }, { float = true })
rule({ class = "^([Ff]erdium)$" }, { float = true })
rule({ title = "^(Picture-in-Picture)$" }, { float = true })
rule({ title = "^(Authentication Required)$" }, { float = true, center = true })
rule({ class = "(codium|codium-url-handler|VSCodium)", title = "negative:(.*codium.*|.*VSCodium.*)" }, { float = true })
rule({ class = "^(com.heroicgameslauncher.hgl)$", title = "negative:(Heroic Games Launcher)" }, { float = true })
rule({ class = "^([Ss]team)$", title = "negative:^([Ss]team)$" }, { float = true })
rule({ class = "([Tt]hunar)", title = "negative:(.*[Tt]hunar.*)" }, { float = true })
rule({ title = "^(Add Folder to Workspace)$" }, { float = true, size = { "monitor_w*0.7", "monitor_h*0.6" }, center = true })
rule({ title = "^(Save As)$" }, { float = true, size = { "monitor_w*0.7", "monitor_h*0.6" }, center = true })
rule({ initial_title = "(Open Files)" }, { float = true, size = { "monitor_w*0.7", "monitor_h*0.6" } })
rule({ title = "^(SDDM Background)$" }, { float = true, center = true, size = { "monitor_w*0.16", "monitor_h*0.12" } })
rule({ title = "(Emulator)" }, { float = true, center = true, size = { "monitor_w*0.16", "monitor_h*0.12" } })
rule({ class = "^(yad)$", title = "^(YAD)$" }, { float = true, center = true, size = { "monitor_w*0.2", "monitor_h*0.2" } })

-- size
rule({ tag = "KooL_Cheat" }, { size = { "monitor_w*0.65", "monitor_h*0.9" } })
rule({ tag = "wallpaper" }, { size = { "monitor_w*0.7", "monitor_h*0.7" } })
rule({ tag = "settings" }, { size = { "monitor_w*0.7", "monitor_h*0.7" } })
rule({ class = "^([Ww]hatsapp-for-linux|ZapZap|com.rtosta.zapzap)$" }, { size = { "monitor_w*0.6", "monitor_h*0.7" } })
rule({ class = "^([Ff]erdium)$" }, { size = { "monitor_w*0.6", "monitor_h*0.7" } })

-- pinning
rule({ title = "^(Picture-in-Picture)$" }, { pin = true, keep_aspect_ratio = true })

-- games
rule({ tag = "games" }, { no_blur = true, fullscreen = false })

-- no initial focus
rule({ class = "^(jetbrains-*)" }, { no_initial_focus = true })
rule({ title = "^(wind.*)$" }, { no_initial_focus = true })

-- SUPER+CTRL+O toggles this tag on the active window (replaces `hyprctl setprop active opaque toggle`)
rule({ tag = "KooL_opaque" }, { opaque = true })

---- LAYER RULES ----
hl.layer_rule({ match = { namespace = "rofi" }, blur = true })
hl.layer_rule({ match = { namespace = "notifications" }, blur = true })
hl.layer_rule({ match = { namespace = "quickshell:overview" }, blur = true, ignore_alpha = 0.5 })
