-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- Agentes de IA (ia-term): se abren maximizados (barra y bordes visibles, como Super + D).
hl.window_rule({match = {class = "^(ia-term)$" }, maximize = true})
-- Para que vuelvan a abrir flotantes, descomenta:
-- hl.window_rule({match = {class = "^(ia-term)$" }, float = true})
-- hl.window_rule({match = {class = "^(ia-term)$" }, size = {"(monitor_w*0.60)", "(monitor_h*0.70)"} })
-- hl.window_rule({match = {class = "^(ia-term)$" }, center = true})
