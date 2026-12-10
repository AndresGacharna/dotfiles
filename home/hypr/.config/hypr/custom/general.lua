-- Keyboard layout
hl.config({
    input = {
        kb_layout = "us,latam",
        kb_options = "grp:alt_shift_toggle",
        numlock_by_default = true,
        sensitivity = 0
    }
})

-- Shadow (Hyprland limita render_power a 1-4; el 10 por defecto equivale a 4)
hl.config({
    decoration = {
        shadow = {
            render_power = 4
        }
    }
})
