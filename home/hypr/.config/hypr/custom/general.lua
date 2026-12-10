-- Keyboard layout
hl.config({
    input = {
        kb_layout = "us,latam",
        kb_options = "grp:alt_shift_toggle",
        numlock_by_default = true,
        sensitivity = 0
    }
})

-- Ligero (Ryzen 3 3200U / Vega 3): sin blur ni sombras, que son lo que más GPU gasta
hl.config({
    decoration = {
        blur = { enabled = false },
        shadow = { enabled = false },
    }
})
