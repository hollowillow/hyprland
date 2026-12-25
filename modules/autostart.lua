hl.on("hyprland.start", 
    function()
        hl.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ 1")
        hl.exec_cmd("awww-daemon")
        hl.exec_cmd("wp random")
        hl.exec_cmd("waybar")
        hl.exec_cmd("hyprsunset")
        hl.exec_cmd("hypridle")
        hl.exec_cmd("$TERMINAL -e tmux new-session -A -s init")
    end
)
