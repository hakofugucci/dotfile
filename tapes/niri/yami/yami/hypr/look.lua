-- yami: its look of Hyprland: input, gaps, borders, animations, blur, written by yami-shell. Do not edit: it is rewritten; your own lines go in your Hyprland config.
hl.config({
    input = { repeat_delay = 250, repeat_rate = 45, numlock_by_default = true, accel_profile = "flat", follow_mouse = 1,
        touchpad = { tap_to_click = true, natural_scroll = true, disable_while_typing = false, tap_and_drag = true, middle_button_emulation = false, clickfinger_behavior = true } },
    general = { gaps_in = 4, gaps_out = { top = 8, right = 8, bottom = 8, left = 8 }, border_size = 2, allow_tearing = false },
    decoration = { rounding = 0, blur = { enabled = true, size = 4, passes = 3, noise = 0.03, vibrancy = 0.2 } },
    animations = { enabled = true },
    misc = { disable_hyprland_logo = true, disable_splash_rendering = true, force_default_wallpaper = 0 },
    xwayland = { force_zero_scaling = true },
})
pcall(hl.config, { decoration = { inactive_opacity = 0.97 } })
pcall(hl.config, { decoration = { shadow = { enabled = false } } })
local function curve(name, spec) pcall(hl.curve, name, spec) end
local function anim(spec) local ok, e = pcall(hl.animation, spec) if not ok then hl.notification.create({ text = "yami animations: " .. tostring(e), timeout = 10000 }) end end
curve("yamiOut", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
curve("yamiLin", { type = "bezier", points = { {0, 0}, {1, 1} } })
curve("yamiWin", { type = "spring", mass = 1, stiffness = 700, damping = 46 })
curve("yamiPop", { type = "spring", mass = 1, stiffness = 800, damping = 50 })
curve("yamiWs", { type = "spring", mass = 1, stiffness = 1000, damping = 63 })
anim({ leaf = "global", enabled = true, speed = 3, bezier = "yamiOut" })
anim({ leaf = "windows", enabled = true, speed = 4, spring = "yamiWin" })
anim({ leaf = "windowsIn", enabled = true, speed = 3.5, spring = "yamiPop", style = "popin 88%" })
anim({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "yamiLin", style = "popin 92%" })
anim({ leaf = "windowsMove", enabled = true, speed = 4, spring = "yamiWin" })
anim({ leaf = "fadeIn", enabled = true, speed = 1.6, bezier = "yamiOut" })
anim({ leaf = "fadeOut", enabled = true, speed = 1.5, bezier = "yamiLin" })
anim({ leaf = "border", enabled = true, speed = 2, bezier = "yamiOut" })
anim({ leaf = "workspaces", enabled = true, speed = 4, spring = "yamiWs", style = "slidevert" })
anim({ leaf = "specialWorkspace", enabled = true, speed = 2, bezier = "yamiOut", style = "fade" })
anim({ leaf = "layers", enabled = false, speed = 1, bezier = "yamiLin" })
anim({ leaf = "fadeLayers", enabled = false, speed = 1, bezier = "yamiLin" })
anim({ leaf = "zoomFactor", enabled = true, speed = 3, bezier = "yamiOut" })
