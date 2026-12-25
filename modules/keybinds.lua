-- https://wiki.hypr.land/Configuring/Basics/Binds/
-- SUBMAPS and KEYBIND SETS ---

require('modules.submaps.passthrough')
require('modules.submaps.print')
require('modules.submaps.media')
require('modules.submaps.bookmark')

local bindings = {
    -- common bindings
    {
        mainMod .. " + SPACE",
        hl.dsp.exec_cmd("rofi -show drun || pkill rofi"),
        { description = "Open program launcher" }
    },
    {
        mainMod .. " + ESCAPE",
        hl.dsp.exec_cmd("power || pkill rofi"),
        { description = "Open power menu" }
    },
    {
        scriptMod .. " + SPACE",
        hl.dsp.exec_cmd("kb-layout || pkill rofi"),
        { description = "Switch keyboard layout" }
    },
    {
        mainMod .. " + O",
        hl.dsp.exec_cmd("sc || pkill rofi"),
        { description = "Search the internet" }
    },
    {
        mainMod .. " + W",
        hl.dsp.exec_cmd("toggle-waybar"),
        { description = "Toggle waybar" }
    },
    {
        mainMod .. " + RETURN",
        hl.dsp.exec_cmd("$TERMINAL"),
        { description = "Spawn a terminal" }
    },
    {
        mainMod .. " + Q",
        hl.dsp.window.close(activewindow),
        { description = "Close active window" }
    },
    {
        mainMod .. " + SHIFT + Q",
        hl.dsp.window.kill(activewindow),
        { description = "Kill active window" }
    },
    {
        mainMod .. " + TAB",
        hl.dsp.window.fullscreen({mode = "fullscreen", action = "toggle", layout_aware = "false"}),
        { description = "Fullscreen active window" }
    },
    {
        mainMod .. " + i",
        hl.dsp.exec_cmd("$TERMINAL --class='script.invisible'"),
        { description = "Spawn a special invisible window" }
    },

    -- special workspace
    {
        mainMod .. " + G",
        hl.dsp.workspace.toggle_special("scratchpad"),
        { description = "Focus scratchpad" }
    },
    {
        mainMod .. " + SHIFT + G",
        hl.dsp.window.move({ workspace = 'special:scratchpad' }),
        { description = "Move focused window to scratchpad" }
    },

    -- mouse bindings
    {
        mainMod .. " + mouse:272",
        hl.dsp.window.drag(),
        { description = "Move a window", mouse = false }
    },
    {
        mainMod .. " + mouse:273",
        hl.dsp.window.resize(),
        { mouse = true }
    },

    -- script keybinds
    {
        scriptMod .. " + w",
        hl.dsp.exec_cmd("wp random"),
        { description = "Change to a random wallpaper" }
    },
    {
        scriptMod .. " + SHIFT + w",
        hl.dsp.exec_cmd("wp select || pkill rofi"),
        { description = "Select wallpaper" }
    },
}
for _, bind in ipairs(bindings) do
    hl.bind(bind[1], bind[2], bind[3])
end

-- using the id for the workspace instead of name,
-- the name method doesn't work even when you define a name with the workspace rules
-- if the workspace is empty before you move to it, it creates a new workspace with a negative int id
for i, ws in pairs(workspaces) do
    hl.bind(mainMod .. " + " .. ws.key,
        hl.dsp.focus({ workspace = i }),
        { description = "Focus workspace " .. ws.name }
    )
    hl.bind(mainMod .. " + SHIFT + " .. ws.key,
        hl.dsp.window.move({ workspace = i }),
        { description = "Move focused window to workspace " .. ws.name }
    )
end
