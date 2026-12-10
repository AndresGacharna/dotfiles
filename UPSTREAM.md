# De dónde sale cada cosa

## end-4/dots-hyprland (GPL-3.0)

<https://github.com/end-4/dots-hyprland>, copiado del commit **21733c3c (2026-11-15)**.
Wiki: <https://end-4.github.io/dots-hyprland-wiki/>

| Aquí | Allá | Cambios |
|---|---|---|
| `home/quickshell/.config/quickshell/ii` | `dots/.config/quickshell/ii` | + pestaña propia `modules/ii/sidebarLeft/Agents.qml`; quitado el chat de IA (`AiChat.qml`, `aiChat/`, `policies.ai = 0`) y el módulo de anime (`Anime.qml`, `anime/`, `services/Booru*.qml`, fondos Konachan/osu!, opciones *Policies*, traducción con Gemini); **créditos propios** en Configuración → Acerca de y en la Bienvenida, con crédito a end-4; **modo compacto** para pantallas de menos de 900 px de alto (`Appearance.qml`: `sizes.compact`, usado en la barra lateral derecha, el calendario y `PagePlaceholder`) |
| `home/hypr/.config/hypr/hyprland`, `hyprland.lua`, `hyprlock*`, `hypridle.conf` | `dots/.config/hypr` | sin cambios |
| `home/hypr/.config/hypr/custom` | `dots/.config/hypr/custom` | mis ajustes: teclado us/latam, sombras, Claude Code flotante, iio-hyprland, selector de tema |
| `home/matugen`, `fuzzel`, `wlogout`, `kvantum`, `fontconfig`, `portal`, `kde-material-you-colors`, `flags` | `dots/.config/...` | sin cambios |
| `home/kitty` | `dots/.config/kitty` | temas propios, FiraCode |
| `home/fish` | `dots/.config/fish` | + atajos de windows-dotfiles, fastfetch, zoxide |
| `packages/pacman.txt`, `aur.txt` | `sdata/dist-arch/illogical-impulse-*/PKGBUILD` (depends) | listas planas |
| `packages/pkgbuilds/*` | `sdata/dist-arch/illogical-impulse-{quickshell-git,microtex-git,bibata-modern-classic-bin}` | sin cambios |

No se trajo: instalador `setup`/`sdata`, soporte Fedora/Gentoo/Nix, zsh, foot, konsole, mpv, thorium, `kdeglobals`/`dolphinrc` (los reescribe KDE).

### Traer mejoras de end-4 a mano

```sh
git clone https://github.com/end-4/dots-hyprland ~/src/dots-hyprland   # o git pull si ya está
diff -ru ~/src/dots-hyprland/dots/.config/quickshell/ii ~/dotfiles/home/quickshell/.config/quickshell/ii
```
Copia lo que te sirva y anota aquí el commit nuevo.

## windows-dotfiles (mío)

<https://github.com/AndresGacharna/windows-dotfiles>

| Aquí | Allá |
|---|---|
| `home/starship` (paleta `catppuccin`) | `powershell/catppuccin-lila.omp.json` |
| `home/kitty/.config/kitty/themes/catppuccin.conf` | esquema de `windows-terminal/settings.json` |
| `home/fastfetch` | `fastfetch/` (icono de SO cambiado a Arch) |
| atajos en `home/fish/.config/fish/config.fish` | `powershell/Microsoft.PowerShell_profile.ps1` |
