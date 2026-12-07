-- Desktop. hyprland.lua falls back to this file for any hostname without its
-- own hosts/<hostname>.lua. Return a table; `autostart` lists extra commands
-- run once at Hyprland startup.
--
-- NOTE: nwg-displays writes hyprlang syntax to monitors.conf, which Hyprland
-- ignores now that hyprland.lua exists. Copy its output here by hand.
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({ output = "DP-1", mode = "2560x1440@143.91", position = "0x0",      scale = 1.0 })
hl.monitor({ output = "DP-2", mode = "1920x1080@60.0",   position = "2560x202", scale = 1.0 })

-- Created at startup (see autostart below); ~/src/scripts/sunshine.sh
-- enables it for the duration of a stream.
hl.monitor({ output = "HEADLESS-1", disabled = true })

-- An enabled monitor claims the lowest free workspace, so park it out of the way.
hl.workspace_rule({ workspace = "99", monitor = "HEADLESS-1", default = true })

return {
    autostart = {
        -- Creates HEADLESS-1 for Sunshine. No hl.* equivalent yet.
        "hyprctl output create headless",
        "sunshine",
    },
}
