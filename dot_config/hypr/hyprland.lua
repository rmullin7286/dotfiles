-- Hyprland configuration, migrated from hyprland.conf (hyprlang) on 2026-08-05.
--
-- Docs:  https://wiki.hypr.land/Configuring/Start/
-- LSP:   stubs live in /usr/share/hypr/stubs (point .luarc.json at them)
-- REPL:  hyprctl repl 'return hl.get_monitors()'
--
-- Hyprland reloads this file the moment it is saved.


------------------
---- MONITORS ----
------------------

-- Monitors and other per-machine settings live in hosts/<hostname>.lua.
-- Hostnames without their own file fall back to hosts/desktop.lua.
local function hostname()
    local f = io.open("/etc/hostname")
    if not f then return "" end
    local name = f:read("l") or ""
    f:close()
    return name
end

local host_module = "hosts." .. hostname()
if not package.searchpath(host_module, package.path) then
    host_module = "hosts.desktop"
end
local machine = require(host_module)


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "dolphin"
local browser     = "librewolf"


-------------------
---- AUTOSTART ----
-------------------

-- Replaces `exec-once`. Fires once, when Hyprland starts (not on config reload).
-- hl.exec_cmd spawns asynchronously, so the old trailing "&" is unnecessary.
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("dunst")
    -- hl.exec_cmd("hypridle")
    hl.exec_cmd("udiskie")

    -- Machine-specific startup commands from hosts/<hostname>.lua
    for _, cmd in ipairs(machine.autostart or {}) do
        hl.exec_cmd(cmd)
    end
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("GTK_THEME", "catppuccin-mocha-blue-standard+default")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        col = {
            -- Gradients are a table of colors plus an angle in degrees.
            active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before turning this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 10,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            size    = 3,
            passes  = 1,

            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- `bezier = name, x0, y0, x1, y1` is now hl.curve with a points table.
hl.curve("myBezier", { type = "bezier", points = { { 0.10, 0.9 }, { 0.1, 1.05 } } })

-- macOS-style spring: damping ratio = damping / (2 * sqrt(stiffness * mass)) ~= 0.95,
-- so it eases in smoothly with almost no bounce. Raise stiffness for a faster
-- settle; lower damping for more bounce.
hl.curve("macos", { type = "spring", mass = 1, stiffness = 100, damping = 19 })

-- `animation = leaf, onoff, speed, curve, style` is now a table.
hl.animation({ leaf = "windows",     enabled = true, speed = 5,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 5,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",      enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8,  bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 6,  spring = "macos", style = "slide" })

-- https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- https://wiki.hypr.land/Configuring/Layouts/Master-Layout/
hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    misc = {
        force_default_wallpaper  = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo    = false, -- If true disables the random hyprland logo / anime girl background. :(
        disable_splash_rendering = true,  -- Disables the splash text at the bottom of the screen
        -- Set so that Steam Big Picture returns to fullscreen after a game exits
        exit_window_retains_fullscreen = true,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Three-finger horizontal swipe on a touchpad switches workspaces.
-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

hl.config({
    gestures = {
        -- Touchpad travel (px) for a full workspace switch. The default (300)
        -- makes the screen outrun your fingers; higher feels closer to macOS.
        workspace_swipe_distance = 700,
    },
})

-- Example per-device config (carried over from the default config; harmless if
-- you own no such device). https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

-- https://wiki.hypr.land/Configuring/Basics/Binds/
local mainMod   = "SUPER"           -- Sets "Windows" key as main modifier
local secondMod = "SUPER + SHIFT"

hl.bind(mainMod   .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod   .. " + B",      hl.dsp.exec_cmd(browser))
hl.bind(secondMod .. " + Q",      hl.dsp.window.close())
hl.bind(mainMod   .. " + M",      hl.dsp.exit())
hl.bind(mainMod   .. " + E",      hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod   .. " + V",      hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod   .. " + P",      hl.dsp.window.pseudo())               -- dwindle
hl.bind(mainMod   .. " + J",      hl.dsp.layout("togglesplit"))
hl.bind(mainMod   .. " + D",      hl.dsp.exec_cmd("~/.config/rofi/bin/launcher"))
hl.bind(mainMod   .. " + F",      hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod   .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))

-- Volume controls (for media keys).
-- Old `bindel` = locked + repeating, old `bindl` = locked.
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh up"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh mute"), { locked = true })

-- Screenshot keybinds
hl.bind(mainMod .. " + Print",         hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh fullscreen"))
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh region"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "d" }))

-- Move/swap windows with mainMod + SHIFT + arrow keys
hl.bind(secondMod .. " + left",  hl.dsp.window.move({ direction = "l" }))
hl.bind(secondMod .. " + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(secondMod .. " + up",    hl.dsp.window.move({ direction = "u" }))
hl.bind(secondMod .. " + down",  hl.dsp.window.move({ direction = "d" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- workspace 10 maps to key 0
    hl.bind(mainMod   .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod   .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(secondMod .. " + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/
hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
