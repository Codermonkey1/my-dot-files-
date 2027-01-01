-- Lyne macOS-style touchpad gestures (managed by lyne-mac-gestures installer)
-- Place in ~/.config/hypr/local/. Lyne automatically loads *.lua in this folder.
-- This intentionally does NOT redefine the existing 3-finger horizontal swipe.
-- Does not interfere with your separate secondary-finger click helper.

local function shell_action(shortcut)
    return function()
        -- Native Lyne / Quickshell global shortcuts, from conf/keybinds.lua
        hl.dispatch(hl.dsp.global(shortcut))
    end
end

-- Three fingers swipe up: Lyne Dashboard Overview (not a window Mission Control).
hl.gesture({
    fingers = 3,
    direction = "up",
    action = shell_action("quickshell:dashboard_overview"),
})

-- Three fingers swipe down: toggle an empty workspace as a "show desktop" view.
-- No windows are closed, minimized, or moved. Repeat the gesture to return.
local desktop_name = "__lyne_mac_desktop__"
local previous_workspace = nil
local function toggle_empty_desktop()
    local current = hl.get_active_workspace()
    if not current then return end

    if current.name == desktop_name then
        hl.dispatch(hl.dsp.focus({ workspace = previous_workspace or "previous" }))
        previous_workspace = nil
    else
        previous_workspace = current.id
        hl.dispatch(hl.dsp.focus({ workspace = "name:" .. desktop_name }))
    end
end

hl.gesture({
    fingers = 3,
    direction = "down",
    action = toggle_empty_desktop,
})

-- Four fingers swipe up: Lyne app launcher (like Launchpad).
hl.gesture({
    fingers = 4,
    direction = "up",
    action = shell_action("quickshell:app_launcher"),
})

-- Four fingers swipe down: Lyne dashboard.
hl.gesture({
    fingers = 4,
    direction = "down",
    action = shell_action("quickshell:dashboard"),
})

-- Four fingers horizontal: native, animated workspace switching.
hl.gesture({
    fingers = 4,
    direction = "horizontal",
    action = "workspace",
})

-- Two-finger pinch is deliberately left to applications (e.g. Firefox) to
-- preserve regular app pinch-to-zoom. Uncomment the following line ONLY if you
-- want compositor-wide zoom instead of application-native pinch behavior:
-- hl.gesture({ fingers = 2, direction = "pinch", action = "cursor_zoom", zoom_level = 1, mode = "live" })
