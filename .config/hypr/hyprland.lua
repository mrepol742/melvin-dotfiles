-- Lua port of hyprland.conf (Hyprland >= 0.57 dropped hyprlang .conf support)
-- Always refer to Hyprland wiki: https://wiki.hypr.land/configuring/
--
-- Layout mirrors the old .conf setup:
--   configs/*.lua      -> pre-configured defaults
--   UserConfigs/*.lua  -> your additions / overrides (loaded after the defaults)
-- The old .conf files are left in place but are no longer read by Hyprland.

local HOME = os.getenv("HOME")
local hypr = HOME .. "/.config/hypr"

-- Re-run modules on every `hyprctl reload` instead of using require()'s cache,
-- and silently skip optional files that don't exist.
local function load(mod)
    local path = hypr .. "/" .. mod:gsub("%.", "/") .. ".lua"
    local f = io.open(path, "r")
    if not f then return end
    f:close()
    package.loaded[mod] = nil
    return require(mod)
end

package.loaded["UserConfigs.01-UserDefaults"] = nil

hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")

-- Initial boot script enable to apply initial wallpapers, theming, new settings etc.
-- as long as ~/.config/hypr/.initial_startup_done is present, initial-boot.sh will not execute
hl.on("hyprland.start", function()
    hl.exec_cmd(hypr .. "/initial-boot.sh")
end)

load("configs.Keybinds")           -- Pre-configured keybinds

-- Load defaults, then user additions/overrides
load("configs.Startup_Apps")
load("UserConfigs.Startup_Apps")

load("configs.ENVariables")        -- Environment variables (defaults)
load("UserConfigs.ENVariables")    -- Environment variables (user)

-- For laptop related
load("configs.Laptops")
load("UserConfigs.Laptops")
load("UserConfigs.LaptopDisplay")

load("configs.WindowRules")        -- Window Rules and Layer Rules (defaults)
load("UserConfigs.WindowRules")    -- Window Rules and Layer Rules (user)

load("configs.SystemSettings")     -- Default config for hypr

load("UserConfigs.UserDecorations")  -- Decorations config file
load("UserConfigs.UserAnimations")   -- Animation config file
load("UserConfigs.UserKeybinds")     -- Put your own keybinds here
load("UserConfigs.UserSettings")     -- Main Hyprland Settings
load("UserConfigs.WorkSpaceRules")

-- nwg-displays
load("monitors")
load("workspaces")
