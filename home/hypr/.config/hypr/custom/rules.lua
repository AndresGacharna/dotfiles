-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- Terminal flotante de Claude Code
hl.window_rule({match = {class = "^(claude-term)$" }, float = true})
hl.window_rule({match = {class = "^(claude-term)$" }, size = {"(monitor_w*0.60)", "(monitor_h*0.70)"} })
hl.window_rule({match = {class = "^(claude-term)$" }, center = true})
