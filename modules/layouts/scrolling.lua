-- scrolling layout configuration
hl.config({
    scrolling = {
        column_width = 0.618,
        explicit_column_widths = "0.382, 0.618, 1"
    }
})

-- window navigation
-- hl.bind(mainMod .. " + j",
--     hl.dsp.window.cycle_next({ next = true }),
--     { description = "", repeating = true }
-- )
-- hl.bind(mainMod .. " + k",
--     hl.dsp.window.cycle_next({ next = false }),
--     { description = "", repeating = true }
-- )

hl.bind(mainMod .. " + j",
    hl.dsp.layout("focus r"),
    { description = "", repeating = true }
)
hl.bind(mainMod .. " + k",
    hl.dsp.layout("focus l"),
    { description = "", repeating = true }
)

hl.bind(mainMod .. " + SHIFT + j",
    hl.dsp.layout("swapcol r"),
    { description = "" }
)
hl.bind(mainMod .. " + SHIFT + k",
    hl.dsp.layout("swapcol l"),
    { description = "" }
)

hl.bind(mainMod .. " + CONTROL + j",
    hl.dsp.layout("colresize -conf"),
    { description = "" }
)
hl.bind(mainMod .. " + CONTROL + k",
    hl.dsp.layout("colresize +conf"),
    { description = "" }
)

hl.bind(mainMod .. " + h",
    hl.dsp.layout("consume_or_expel prev"),
    { description = "" }
)
hl.bind(mainMod .. " + SHIFT + h",
    hl.dsp.layout("consume_or_expel next"),
    { description = "" }
)
