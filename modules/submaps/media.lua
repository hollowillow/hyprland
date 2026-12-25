local bindings = {
    -- screen settings
    {
        "XF86MonBrightnessUp",
        hl.dsp.exec_cmd("hyprctl hyprsunset gamma +10"),
        { description = "Increase screen brightness" }
    },
    {
        "XF86MonBrightnessDown",
        hl.dsp.exec_cmd("hyprctl hyprsunset gamma -10"),
        { description = "Lower screen brightness" }
    },

    {
        mainMod .. " + XF86MonBrightnessUp",
        hl.dsp.exec_cmd("hyprctl hyprsunset temperature +100"),
        { description = "Increase screen temperature" }
    },
    {
        mainMod .. " + XF86MonBrightnessDown",
        hl.dsp.exec_cmd("hyprctl hyprsunset temperature -100"),
        { description = "Lower screen temperature" }
    },

    -- playback settings
    {
        "XF86AudioNext",
        hl.dsp.exec_cmd("playerctl --player=mpv,%any next"),
        { description = "Media playback next" }
    },
    {
        "XF86AudioPlay",
        hl.dsp.exec_cmd("playerctl --player=mpv,%any play-pause"),
        { description = "Media playback toggle pause" }
    },
    {
        "XF86AudioPrev",
        hl.dsp.exec_cmd("playerctl --player=mpv,%any previous"),
        { description = "Media playback previous" }
    },

    -- sink and source settings
    {
        "XF86AudioRaiseVolume",
        hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
        { description = "Raise sink volume", repeating = true }
    },
    {
        "XF86AudioLowerVolume",
        hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%-"),
        { description = "Lower sink volume", repeating = true }
    },
    {
        "XF86AudioMute",
        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
        { description = "Mute sink volume", repeating = true }
    },

    {
        mainMod .. " + XF86AudioRaiseVolume",
        hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SOURCE@ 5%+"),
        { description = "Raise source volume", repeating = true }
    },
    {
        mainMod .. " + XF86AudioLowerVolume",
        hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SOURCE@ 5%-"),
        { description = "Lower source volume", repeating = true }
    },
    {
        mainMod .. " + XF86AudioMute",
        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
        { description = "Mute source volume", repeating = true }
    },
}
for _, bind in ipairs(bindings) do
    hl.bind(bind[1], bind[2], bind[3])
end
