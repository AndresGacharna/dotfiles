-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

hl.on("hyprland.start", function ()
    -- Auto-rotate screen + touch input based on accelerometer (iio-hyprland)
    hl.exec_cmd("$HOME/.local/bin/iio-hyprland eDP-1")
end)
