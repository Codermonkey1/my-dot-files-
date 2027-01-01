-- Managed by Quickshell (Settings > Hyprland). Changes here are overwritten;
-- edit the values from the settings window or in state.json instead.

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 5,
        border_size = 2,
        layout = "dwindle",
    },
    scrolling = {
        column_width = 0.5,
        focus_fit_method = 1,
        fullscreen_on_one_column = true,
        direction = "right",
    },
    decoration = {
        rounding = 7,
        inactive_opacity = 1,
        blur = {
            enabled = false,
            size = 1,
            passes = 1,
        },
        shadow = {
            enabled = true,
        },
    },
    animations = {
        enabled = true,
    },
    render = {
        cm_auto_hdr = 1,
    },
    input = {
        sensitivity = 0.1,
        force_no_accel = false,
        repeat_delay = 250,
        repeat_rate = 25,
        kb_layout = "us",
        kb_variant = "",
        kb_options = "",
        kb_model = "",
        numlock_by_default = false,
        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = true,
        },
    },
})

-- Mouse cursor
hl.env("XCURSOR_THEME", "breeze_cursors", true)
hl.env("XCURSOR_SIZE", "24", true)
hl.env("HYPRCURSOR_THEME", "breeze_cursors")
hl.env("HYPRCURSOR_SIZE", "24")

-- Touchpads on or off
hl.device({ name = "syna2ba6:00-06cb:cefe-touchpad", enabled = true })
hl.device({ name = "elan07fb:00-04f3:321a-touchpad", enabled = true })
hl.device({ name = "dell0816:00-044e:120a-touchpad", enabled = true })
hl.device({ name = "synps/2-synaptics-touchpad", enabled = true })

-- Default apps (lyne_apps is defined in conf/keybinds.lua)
if lyne_apps then
    lyne_apps({ terminal = "kitty", file_manager = "dolphin", browser = "/usr/lib/firefox/firefox" })
end

-- Special workspaces (lyne_specials is defined in conf/specials.lua)
if lyne_specials then
    lyne_specials({
        { id = "whatsapp", name = "WhatsApp", command = "lyne whatsapp", class = "^(chrome-web\\.whatsapp\\.com__-Default)$", keys = "SUPER + W", move_keys = "SUPER + SHIFT + W", autostart = false },
        { id = "music", name = "Music", command = "youtube-music", class = "", keys = "SUPER + M", move_keys = "SUPER + SHIFT + M", autostart = false },
    })
end

-- Workspaces per monitor (lyne_workspaces is defined in conf/workspaces.lua)
if lyne_workspaces then
    lyne_workspaces({ skip_empty = false, wrap = false, lid_off = false })
end

-- Apps started at login (lyne_autostart is defined in conf/autostart.lua)
if lyne_autostart then
    lyne_autostart({
    })
end

-- Keyboards with their own layouts

-- Navigation keys (lyne_bind_preset is defined in conf/binds.lua)
if lyne_bind_preset then
    lyne_bind_preset("both")
end

-- Keybinds changed in Settings (lyne_rebind is defined in conf/binds.lua)
if lyne_rebind then
    lyne_rebind("maximize", "SUPER + slash")
end
