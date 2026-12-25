-- IMPORT MODULES
require('modules.variables')
require('modules.config')
require('modules.workspaces')
require('modules.windows')
require('modules.animations')
require('modules.keybinds')

-- AUTOSTART --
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

-- MONITORS --
hl.monitor({
    output = "",
    mode = "2560x1440@144",
    position = "0x0",
    scale = "1",
    -- transform = "1", -- vertical monitor
})
