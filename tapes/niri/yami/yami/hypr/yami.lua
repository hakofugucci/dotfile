-- yami: the parts switched on in settings → system → compositor, and the shell's autostart, written by yami-shell. Do not edit: it is rewritten; your own lines go in your Hyprland config.
local home = os.getenv("HOME") or ""
local path = os.getenv("PATH") or "/usr/bin"
if not (":" .. path .. ":"):find(":" .. home .. "/.local/bin:", 1, true) then hl.env("PATH", home .. "/.local/bin:" .. path) end
hl.env("__GL_SHADER_DISK_CACHE_SKIP_CLEANUP", "1")
hl.env("MESA_SHADER_CACHE_MAX_SIZE", "12G")
local cfg = os.getenv("XDG_CONFIG_HOME")
if not cfg or cfg:sub(1, 1) ~= "/" then cfg = home .. "/.config" end
local dir = cfg .. "/yami/hypr/"
local function part(name)
    local f = io.open(dir .. name, "r")
    if not f then return end
    f:close()
    local ok, e = pcall(dofile, dir .. name)
    if not ok then hl.notification.create({ text = "yami " .. name .. ": " .. tostring(e), timeout = 10000 }) end
end
part("look.lua")
part("colors.lua")
part("cursor.lua")
part("rules.lua")
part("binds.lua")
part("monitors.lua")

-- a restarted shell takes the screen lock back, as under niri
pcall(hl.config, { misc = { allow_session_lock_restore = true } })

-- the shell (a second copy exits by itself) and the clipboard history
hl.on("hyprland.start", function()
    hl.exec_cmd("n=0; until yami-shell; do n=$((n+1)); [ $n -ge 10 ] && break; sleep 1; done")
    hl.exec_cmd("wl-paste --type text --watch sh -c 'wl-paste --list-types 2>/dev/null | grep -qx x-kde-passwordManagerHint || cliphist store'")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
