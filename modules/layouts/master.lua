-- master layout configuration
hl.config({
    master = {
        mfact = 0.618,
        orientation = "left",
        new_status = "slave",
    }
})

-- window navigation
hl.bind(mainMod .. " + j",
    hl.dsp.layout("cyclenext"),
    { description = "Focus next window in master layout" }
)
hl.bind(mainMod .. " + k",
    hl.dsp.layout("cycleprev"),
    { description = "Focus previous window in master layout" }
)
hl.bind(mainMod .. " + h",
    hl.dsp.layout("focusmaster"),
    { description = "Focus master" }
)
hl.bind(mainMod .. " + SHIFT + j",
    hl.dsp.layout("swapnext"),
    { description = "Swap current window with next window" }
)
hl.bind(mainMod .. " + SHIFT + k",
    hl.dsp.layout("swapprev"),
    { description = "Swap current window with previous window" }
)
hl.bind(mainMod .. " + SHIFT + h",
    hl.dsp.layout("swapwithmaster"),
    { description = "Swap current window with master window" }
)
hl.bind(mainMod .. " + CONTROL + j",
    hl.dsp.layout("rollnext"),
    { description = "Rotate stack forward" }
)
hl.bind(mainMod .. " + CONTROL + k",
    hl.dsp.layout("rollprev"),
    { description = "Rotate stack backward" }
)

-- sumbap with auto reset
hl.bind(mainMod .. " + SHIFT + M",
    hl.dsp.submap("ORIENTATION"),
    { description = "Enter master layout orientation submap" }
)
hl.define_submap("ORIENTATION", "reset", function()
    hl.bind("g", hl.dsp.layout("orientationcenter"))
    hl.bind("h", hl.dsp.layout("orientationleft"))
    hl.bind("j", hl.dsp.layout("orientationbottom"))
    hl.bind("k", hl.dsp.layout("orientationtop"))
    hl.bind("l", hl.dsp.layout("orientationright"))
    hl.bind("catchall", hl.dsp.submap("reset"))
end)

-- submap that needs to be exited
hl.bind(mainMod .. " + M",
    hl.dsp.submap("RATIO"),
    { description = "Enter master layout ratio submap" }
)
hl.define_submap("RATIO", function()
    hl.bind("j",
        hl.dsp.layout("mfact -0.01"),
        { description = "Decrease master layout ratio", repeating = true }
    )
    hl.bind("k",
        hl.dsp.layout("mfact +0.01"),
        { description = "Increase master layout ratio", repeating = true }
    )
    hl.bind("g",
        hl.dsp.layout("mfact exact 0.618"),
        { description = "Reset master layout ratio" }
    )
    hl.bind("catchall", hl.dsp.no_op())
    hl.bind("escape", hl.dsp.submap("reset"))
end)
