-- Decorations config file
-- See https://wiki.hypr.land/configuring/core/config-options/

-- Wallust still writes its colors to wallust/wallust-hyprland.conf ($colorN = rgb(...)).
-- Parse that file here so wallpaper-based theming keeps working without changing wallust.
local colors = {}
local f = io.open(os.getenv("HOME") .. "/.config/hypr/wallust/wallust-hyprland.conf", "r")
if f then
    for line in f:lines() do
        local name, value = line:match("^%s*%$([%w_]+)%s*=%s*(.-)%s*$")
        if name then colors[name] = value end
    end
    f:close()
end

local function color(name, fallback)
    return colors[name] or fallback
end

hl.config({
    general = {
        border_size = 2,
        gaps_in     = 4,
        gaps_out    = 4,
        col = {
            active_border   = color("color12", "rgb(5EAEC3)"),
            inactive_border = color("color10", "rgb(727887)"),
        },
    },

    decoration = {
        rounding           = 5,
        active_opacity     = 1.0,
        inactive_opacity   = 1.0,
        fullscreen_opacity = 1.0,

        dim_inactive = false,
        dim_strength = 0.1,
        dim_special  = 0.8,

        shadow = {
            enabled        = false,
            range          = 3,
            render_power   = 1,
            color          = color("color12", "rgb(5EAEC3)"),
            color_inactive = color("color10", "rgb(727887)"),
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 2,
            ignore_opacity    = true,
            new_optimizations = true,
            special           = true,
            popups            = true,
        },
    },

    group = {
        col = {
            border_active = color("color15", "rgb(EBE6E9)"),
        },
        groupbar = {
            col = {
                active = color("color0", "rgb(000004)"),
            },
        },
    },
})
