-- Keyboard layout
hl.config({
    input = {
        kb_layout = "us,latam",
        kb_options = "grp:alt_shift_toggle",
        numlock_by_default = true,
        sensitivity = 0
    }
})

-- Punto medio (Ryzen 3 3200U / Vega 3): blur con xray (solo difumina el fondo y lo
-- guarda en caché) y 2 pasadas en vez de 3. Sin sombras, que se ven poco y cuestan.
hl.config({
    decoration = {
        blur = {
            enabled = true,
            xray = true,
            new_optimizations = true,
            passes = 2,
            size = 8,
        },
        shadow = { enabled = false },
    }
})

-- Aviso "la aplicación no responde": por defecto salta tras 5 pings perdidos y en este
-- equipo de 2 núcleos aparece en pausas cortas (recargas, tareas pesadas). 15 = solo cuelgues reales.
hl.config({
    misc = {
        anr_missed_pings = 15
    }
})
