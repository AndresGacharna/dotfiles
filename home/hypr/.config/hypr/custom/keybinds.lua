-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- Claude Code en ~ (ventana en mosaico, como Super + Enter)
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd("$HOME/.local/bin/ia-term claude"), { description = "App: Claude Code" })

-- Selector de tema (catppuccin | aetha | material)
hl.bind("SUPER + ALT + T", hl.dsp.exec_cmd("$HOME/.local/bin/theme menu"), { description = "Tema: cambiar" })
