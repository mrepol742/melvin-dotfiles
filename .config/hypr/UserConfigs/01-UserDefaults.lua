-- Settings for User defaults apps - set your default terminal and file manager here
-- Required by configs/Keybinds.lua

return {
    edit          = os.getenv("EDITOR") or "nano",
    term          = "kitty",   -- Terminal
    files         = "thunar",  -- File Manager
    search_engine = "https://www.google.com/search?q={}",
}
