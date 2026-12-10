-- Workspaces per monitor: 1-5 on the main (left) monitor, 6-10 on the right monitor.
-- NOTE: nwg-displays can overwrite this file if you save workspace assignments from it.

local LEFT, RIGHT = "HDMI-A-1", "DVI-D-1"

for i = 1, 10 do
    hl.workspace_rule({
        workspace  = tostring(i),
        monitor    = i <= 5 and LEFT or RIGHT,
        default    = (i == 1 or i == 6),
        persistent = true,
    })
end
