# dotfiles

Mi escritorio de Arch Linux: **Hyprland** + **Quickshell (illogical-impulse)**, terminal **kitty** con **fish**, y el mismo estilo lila de mis [windows-dotfiles](https://github.com/AndresGacharna/windows-dotfiles): prompt catppuccin-lila y fastfetch con el logo de AETHA.

Basado en [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (ver [UPSTREAM.md](UPSTREAM.md)), pero sin depender de él: sin su instalador, sin sus metapaquetes, y sin las partes que no uso.

## Temas

Tres temas para todo el escritorio (barra, Hyprland, pantalla de bloqueo, GTK, kitty, prompt y logo):

| Tema | Colores |
|---|---|
| `catppuccin` (por defecto) | Catppuccin Macchiato lila: los hex exactos de la terminal de Windows |
| `aetha` | Colores de marca AETHA (rojo `#FF134C`), hex exactos |
| `material` | Generados del fondo de pantalla con matugen (lo original de end-4) |

Los temas fijos viven en `themes/*.json` (13 colores base). `themes/render.py` rellena las plantillas de matugen con esos colores, sin generar nada del fondo, y deriva los roles Material 3 que usa Quickshell. Para crear otro tema, copia un `.json` y agrégalo al `case` de `theme`.

```sh
theme aetha        # cambiar
theme              # ver el actual
```

O con **Super + Alt + T** (selector en fuzzel). Es liviano: no deja nada corriendo, solo reescribe la config y recarga.

## Agentes de IA

La barra lateral izquierda (**Super + A**) abre en su primera pestaña, **Agentes**:
**Claude Code**, **Antigravity** (`agy`) y **OpenCode**, cada uno en una kitty maximizada (como Super + D) dentro de la carpeta que elijas (`~`, `~/dotfiles` o tus repos recientes de `~/repos`).
"Continuar la última sesión" les pasa `--continue`. Al salir del agente queda fish abierto en esa carpeta.

- Desde la terminal: `ia-term claude ~/repos/myprojects/tesloshop --continue`
- **Super + Alt + C** abre Claude Code en `~`.
- Panel: `home/quickshell/.config/quickshell/ii/modules/ii/sidebarLeft/Agents.qml`. Lanzador: `home/bin/.local/bin/ia-term`.

## Ligero

Pensado para un Ryzen 3 3200U con 6 GB de RAM:

- Hyprland con blur ligero: `xray` (solo difumina el fondo y lo cachea), 2 pasadas, sin sombras (`hypr/custom/general.lua`).
- Quickshell con transparencias, pero sin parallax del fondo.
- **Bloqueo (hyprlock)**: usa la paleta del tema y tu fondo actual difuminado; al cambiar el fondo con un tema fijo se repinta solo.
- **Modo compacto automático**: en pantallas de menos de 900 px de alto, la barra lateral derecha es más angosta (400 px) y el calendario más chico, para que quepan las notificaciones. En monitores grandes se ve como el original.
- En los temas fijos no corre matugen ni `kde-material-you-colors`, ni al cambiar el fondo.

Fuente: **FiraCode Nerd Font** en la terminal y el texto monoespaciado, igual que en Windows. La interfaz sigue con Google Sans Flex.

## Qué trae

| Carpeta en `home/` | Qué es |
|---|---|
| `hypr` | Hyprland (Lua), hypridle, hyprlock. Lo mío va en `custom/` |
| `quickshell` | La barra, paneles y widgets (illogical-impulse) |
| `illogical-impulse` | `config.json` de Quickshell |
| `kitty`, `fish`, `starship` | Terminal, shell y prompt; atajos portados del perfil de PowerShell (`ayuda` los lista) |
| `fastfetch` | Bienvenida con el logo de AETHA en Braille |
| `matugen`, `fuzzel`, `wlogout`, `kvantum`, `fontconfig`, `portal`, `kde-material-you-colors`, `flags`, `icons` | Tema de apps y utilidades |
| `bin` | Comandos `theme` e `ia-term` |

`packages/` tiene la lista de paquetes (`pacman.txt`, `aur.txt`) y los PKGBUILD que compilan algo (Quickshell fijado a un commit, MicroTeX y el cursor Bibata).

## Instalar en un PC nuevo

```sh
git clone https://github.com/AndresGacharna/dotfiles ~/dotfiles
~/dotfiles/install.sh --packages
```

`install.sh` usa **GNU Stow**: crea symlinks de `~/dotfiles/home/*` hacia `~`. Si ya había una configuración, la mueve a `~/.dotfiles-backup/<fecha>/`. Se puede correr otra vez sin problema.

Viniendo de la instalación de end-4, una sola vez: `~/dotfiles/packages/migrate-from-end4.sh` quita los metapaquetes `illogical-impulse-*` sin desinstalar lo que usan.

## Táctil

- **Botón ⌨ en la barra** (o **Super + K**): abre el teclado en pantalla. El 📌 lo fija y las ventanas se acomodan encima.
- Botón **🎤 dictado** del teclado: dictado por voz sin internet (nerd-dictation + Vosk en español), escribe donde esté el cursor. Una vez: `dictado setup` (~90 MB en `~/.local/share/dictado`). Desde la terminal: `dictado`.
- Las teclas se iluminan, crecen un poco y hacen clic al tocarlas; el ancho del teclado se ajusta a la pantalla.
- El botón **US/LA** del teclado cambia el idioma (inglés ↔ latinoamericano con ñ) en todos los teclados a la vez (`kb-switch`). El teclado en pantalla dibuja las letras del idioma activo.
- En pantallas bajas (modo compacto) las teclas miden 36 px y la barra de arriba 36 px, para que quepa todo.
- Barra ajustada a 1366 px: 5 escritorios, solo los botones de captura y teclado, y los bloques del centro (música, recursos, reloj) más angostos.
- **Pantalla vertical** (girada, `iio-hyprland`): el modo compacto mira el lado más corto, así que sigue activo; la barra oculta música, fecha, swap e indicador de idioma para que nada se encime; la batería siempre se ve.

## Sistema (swap y batería)

`system/` tiene la config que va fuera de `~` (necesita sudo):

```sh
~/dotfiles/system/install-system.sh
```

- **zram** del tamaño de la RAM (comprimido con zstd, ocupa ~1/3 real).
- `swappiness = 180` y los ajustes de la ArchWiki para zram.
- **zswap apagado** (con zram comprime dos veces lo mismo).
- La partición swap del disco queda de respaldo, con prioridad baja.
- **TLP** (`etc/tlp.d/01-dotfiles.conf`): sin turbo en batería, ahorro en PCIe/Wi-Fi/USB/audio, y Bluetooth apagado en batería si no hay nada conectado. El umbral de carga lo sigue manejando el modo conservación de Lenovo.

## Batería

**Turbo del procesador** (Ryzen 3 3200U: 2.6 GHz normal, hasta 3.5 GHz con turbo):

| | Con cargador | Con batería |
|---|---|---|
| Antes (sin gestor) | turbo | turbo (siempre, gastaba más que Windows) |
| Windows (plan Equilibrado) | turbo | turbo moderado; al 20 % ahorro de batería |
| Ahora (TLP) | turbo | **sin turbo** (máx. 2.6 GHz): más ahorro que Windows |

- `sudo tlp ac`: rendimiento completo con batería por un rato (compilar, jugar).
- `sudo tlp start`: vuelve al modo automático.
- `tlp-stat -s`: estado.

**Modo conservación de Lenovo** (cuida la salud de la batería limitando la carga a ~60 %). Scripts en `~/repos/myscripts/battery-conservation/`:

| Comando | Qué hace |
|---|---|
| `toggle.sh on` | Carga solo hasta ~60 % (útil si pasas el día enchufado) |
| `toggle.sh off` | Carga al 100 % (antes de salir sin cargador) |
| `toggle.sh` | Alterna |
| `toggle.sh status` | Muestra el estado |

No necesitan sudo. Al arrancar el PC queda en **100 %** (servicio `battery-conservation-default`). TLP no toca este ajuste.

**En la barra:** tocar la batería alterna **100 % ↔ 60 %** (con 60 % aparece un 🛡 junto a la batería). Desde la terminal: `battery-conservation [100|60|toggle|status]`.

Modos nativos del firmware (`/sys/class/power_supply/BAT1/charge_types`), sin procesos extra:

| Modo | Qué hace | Cuándo |
|---|---|---|
| `Fast` | Carga rápida: más corriente, carga antes pero calienta y desgasta más | Apuro antes de salir (necesita root) |
| `Standard` | Carga normal hasta 100 % | Uso diario con batería |
| `Long_Life` | Conservación: se detiene en ~60 % | Si pasas el día enchufado |

El firmware no permite otros topes (como 80 %).

## Actualizar el PC

```sh
actualizar
```

Hace `yay -Syu` (oficiales + AUR), recompila Quickshell si el Qt nuevo lo dejó incompatible (con el PKGBUILD de `packages/pkgbuilds/quickshell-git`) y al final dice si hay que reiniciar (kernel nuevo) o recargar la barra (**Ctrl + Super + R**). Mejor con el cargador conectado.

## Guardar cambios

Como son symlinks, edita tus archivos de siempre (`~/.config/...`) y luego:

```sh
~/dotfiles/sync.sh "lo que cambié"
```

Hace commit y push. Sin mensaje pone la fecha. Atajo en fish: `guardar "lo que cambié"`. Notas rápidas de todo: `ayuda`.

## Cambiar el logo

```sh
python ~/.config/fastfetch/make_aetha_logo.py <imagen.png> ~/.config/fastfetch/aetha-lila.txt 32 braille
```

## Licencia

GPL-3.0, la misma de end-4/dots-hyprland, del que viene gran parte de la config.
