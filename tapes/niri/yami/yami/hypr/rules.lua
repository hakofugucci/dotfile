-- yami: window and layer rules (settings → look, windows, games), written by yami-shell. Do not edit: it is rewritten; your own lines go in your Hyprland config.
local function rule(spec) local ok, e = pcall(hl.window_rule, spec) if not ok then hl.notification.create({ text = "yami rules: " .. tostring(e), timeout = 10000 }) end end
local function layer(spec) local ok, e = pcall(hl.layer_rule, spec) if not ok then hl.notification.create({ text = "yami rules: " .. tostring(e), timeout = 10000 }) end end
rule({ match = { class = "(^org\\.pulseaudio\\.pavucontrol$|^nm-connection-editor$|^xdg-desktop-portal|^yami-files-pick$)" }, float = true })
rule({ match = { title = "^(Open|Save|Открыть|Сохранить)( (File|Files|Folder|As|Image)| (файл|файлы|папку|как))?(…|\\.\\.\\.)?$" }, float = true, center = true })
rule({ match = { class = "(^feh$|^imv$|^mpv$|^nsxiv$|^org\\.gnome\\.Loupe$|^org\\.gnome\\.Showtime$|^org\\.gnome\\.eog$|^org\\.kde\\.gwenview$|^qimgv$|^swayimg$|^sxiv$|^vlc$|^yami-play$|^yami-view$)" }, float = true, center = true })
rule({ match = { title = "^(Picture-in-Picture|Картинка в картинке)$" }, float = true, pin = true })
rule({ match = { class = "(^yami-play$|^yami-view$|^mpv$|^vlc$|^org\\.gnome\\.Showtime$|^imv$|^swayimg$)" }, opacity = "1.0 override 1.0 override" })
rule({ match = { class = "(^steam_app_|^gamescope$)" }, border_size = 0, rounding = 0, fullscreen = true })
layer({ match = { namespace = "^yami-(bar|dock|popup|menu|launcher|power|settings|walls|osd|notif|widget|reply|title|auth|screen|emoji|maskedit)$" }, blur = true, ignore_alpha = 0.3 })
layer({ match = { namespace = "^(yami-notif|yami-osd|yami-curtain-badge)$" }, no_screen_share = true })
layer({ match = { namespace = "^yami-" }, no_anim = true })
