
---@module 'hl'

--################

--## AUTOSTART ###

--################

-- Autostart necessary processes (like notifications daemons, status bars, etc>

-- Or execute your favorite apps at launch like this:

-- exec-once = $terminal

-- exec-once = nm-applet &

-- exec-once = waybar & hyprpaper & firefox



-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 4 && waybar &")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("awww img ~/.config/hypr/hyprlock_asqsets/current_wallpaper.jpg")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("sleep 4 && ~/.config/hypr/scripts/parallax.sh &")
    hl.exec_once("cliphist wipe")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-- Exec (run every reload)
hl.on("config.reloaded", function()
    hl.exec_cmd("hyprctl dispatch submap global")
end)
