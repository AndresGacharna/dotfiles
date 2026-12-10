# dotfiles

Mi escritorio de Arch Linux: **Hyprland** + **Quickshell (illogical-impulse)**, terminal **kitty** con **fish**, y el mismo estilo lila de mis [windows-dotfiles](https://github.com/AndresGacharna/windows-dotfiles): prompt catppuccin-lila y fastfetch con el logo de AETHA.

Basado en [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (ver [UPSTREAM.md](UPSTREAM.md)), pero sin depender de él: sin su instalador, sin sus metapaquetes, y sin las partes que no uso.

## Temas

Tres temas para todo el escritorio (barra, Hyprland, pantalla de bloqueo, GTK, kitty, prompt y logo):

| Tema | Colores |
|---|---|
| `catppuccin` | Catppuccin Macchiato lila, igual que la terminal de Windows |
| `aetha` | Colores de marca AETHA (rojo `#FF134C`) |
| `material` | Generados del fondo de pantalla (lo original de end-4) |

```sh
theme aetha        # cambiar
theme              # ver el actual
```

O con **Super + Alt + T** (selector en fuzzel). Es liviano: no deja nada corriendo, solo reescribe la config y recarga.

## Qué trae

| Carpeta en `home/` | Qué es |
|---|---|
| `hypr` | Hyprland (Lua), hypridle, hyprlock. Lo mío va en `custom/` |
| `quickshell` | La barra, paneles y widgets (illogical-impulse) |
| `illogical-impulse` | `config.json` de Quickshell |
| `kitty`, `fish`, `starship` | Terminal, shell y prompt; atajos portados del perfil de PowerShell (`ayuda` los lista) |
| `fastfetch` | Bienvenida con el logo de AETHA en Braille |
| `matugen`, `fuzzel`, `wlogout`, `kvantum`, `fontconfig`, `portal`, `kde-material-you-colors`, `flags`, `icons` | Tema de apps y utilidades |
| `bin` | Comando `theme` |

`packages/` tiene la lista de paquetes (`pacman.txt`, `aur.txt`) y los PKGBUILD que compilan algo (Quickshell fijado a un commit, MicroTeX y el cursor Bibata).

## Instalar en un PC nuevo

```sh
git clone https://github.com/AndresGacharna/dotfiles ~/dotfiles
~/dotfiles/install.sh --packages
```

`install.sh` usa **GNU Stow**: crea symlinks de `~/dotfiles/home/*` hacia `~`. Si ya había una configuración, la mueve a `~/.dotfiles-backup/<fecha>/`. Se puede correr otra vez sin problema.

Viniendo de la instalación de end-4, una sola vez: `~/dotfiles/packages/migrate-from-end4.sh` quita los metapaquetes `illogical-impulse-*` sin desinstalar lo que usan.

## Guardar cambios

Como son symlinks, edita tus archivos de siempre (`~/.config/...`) y luego:

```sh
~/dotfiles/sync.sh "lo que cambié"
```

Hace commit y push. Sin mensaje pone la fecha.

## Cambiar el logo

```sh
python ~/.config/fastfetch/make_aetha_logo.py <imagen.png> ~/.config/fastfetch/aetha-lila.txt 32 braille
```

## Licencia

GPL-3.0, la misma de end-4/dots-hyprland, del que viene gran parte de la config.
