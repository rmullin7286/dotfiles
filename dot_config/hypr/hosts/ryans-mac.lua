-- MacBook (hostname "ryans-mac"). Loaded by hyprland.lua when /etc/hostname matches.
-- Return a table; `autostart` lists extra commands run once at Hyprland startup.

hl.monitor({ output = "eDP-1", mode = "2560x1600@59.972", position = "0x0", scale = 2.0 })

-- Brightness keys (needs brightnessctl). Locked = works on the lock screen,
-- repeating = holding the key keeps changing it.
-- Screen (F1/F2):
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl --class=backlight set 5%+"),  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl --class=backlight set 5%-"),  { locked = true, repeating = true })
-- Keyboard backlight (F5/F6):
hl.bind("XF86KbdBrightnessUp",   hl.dsp.exec_cmd("brightnessctl --device=smc::kbd_backlight set 10%+"), { locked = true, repeating = true })
hl.bind("XF86KbdBrightnessDown", hl.dsp.exec_cmd("brightnessctl --device=smc::kbd_backlight set 10%-"), { locked = true, repeating = true })

return {
    autostart = {},
}
