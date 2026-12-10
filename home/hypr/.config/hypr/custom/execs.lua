-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

hl.on("hyprland.start", function ()
    -- Auto-rotate screen + touch input based on accelerometer (iio-hyprland)
    hl.exec_cmd("$HOME/.local/bin/iio-hyprland eDP-1")
    -- El sensor se "duerme" en reposo y la pantalla no gira: lo leemos 1 vez/seg (ver el script)
    hl.exec_cmd("$HOME/.local/bin/sensor-keepalive")
    -- Tope de carga simulado en 80 % (revisa 1 vez/min; ver el script)
    hl.exec_cmd("$HOME/.local/bin/battery-conservation watch")
end)
