# fish: base de end-4/dots-hyprland + atajos de windows-dotfiles (perfil de PowerShell)

if status is-interactive
    set fish_greeting

    # Prompt catppuccin-lila (starship) con prompt transitorio, como en oh-my-posh
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end

    # zoxide (z <carpeta>)
    type -q zoxide; and zoxide init fish | source

    # Bienvenida con el logo de AETHA (solo en terminales gráficas, no en la TTY)
    if test "$TERM" != "linux"; and not set -q IA_TERM; and type -q fastfetch
        fastfetch
    end

    # --- de end-4 ---
    # kitty no limpia bien con clear
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar clear
    alias claer clear
    alias pamcan pacman
    alias q 'qs -c ii'
    if test "$TERM" != "linux"
        alias ls 'eza --icons=auto'
        alias ll 'eza -l --icons=auto --git'
        alias la 'eza -la --icons=auto --git'
    end
    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end

    # --- de windows-dotfiles ---
    alias gs 'git status'
    alias ga 'git add .'
    alias gp 'git push'
    alias gpush 'git push'
    alias gpull 'git pull'
    alias gcl 'git clone'
    function gcom -d "git add . y commit con mensaje"
        git add .; and git commit -m "$argv"
    end
    function lazyg -d "git add . , commit y push"
        git add .; and git commit -m "$argv"; and git push
    end
    function mkcd -d "crear carpeta y entrar"
        mkdir -p $argv[1]; and cd $argv[1]
    end
    function ff -d "buscar archivos por nombre"
        find . -iname "*$argv[1]*" 2>/dev/null
    end
    function k9 -d "matar procesos por nombre"
        pkill -9 -f $argv[1]
    end
    alias docs 'cd ~/Documents'
    alias dots 'cd ~/dotfiles'

    # Guardar la configuración en GitHub (igual que ~/dotfiles/sync.sh)
    function guardar -d "sube tus cambios de configuración a GitHub"
        ~/dotfiles/sync.sh $argv
    end

    function ayuda -d "notas rápidas de esta config"
        set -l t (set_color -o c6a0f6); set -l n (set_color normal); set -l g (set_color 8087a2)
        echo
        echo $t"── Mantener el PC ─────────────────────────────"$n
        echo "  actualizar            programas al día (Arch + AUR + Quickshell)"
        echo "                        $g""al final te dice si hay que reiniciar$n"
        echo "  guardar \"lo que hice\"  sube TU configuración a GitHub"
        echo "                        $g""úsalo después de cambiar colores, atajos, barra...$n"
        echo "  $g""actualizar = internet → tu PC   ·   guardar = tu PC → GitHub$n"
        echo
        echo $t"── Apariencia y batería ───────────────────────"$n
        echo "  theme catppuccin|aetha|material    (o Super+Alt+T)"
        echo "  battery-conservation 100|60        (o toca la batería en la barra)"
        echo
        echo $t"── Apps y voz ─────────────────────────────────"$n
        echo "  ia-term claude|agy|opencode [carpeta]   (o Super+A → Agentes)"
        echo "  dictado                                 (o 🎤 en el teclado en pantalla)"
        echo
        echo $t"── Atajos útiles ──────────────────────────────"$n
        echo "  Super+Enter terminal · Super+A panel izq. · Super+N panel der."
        echo "  Super+K teclado · Super+D maximizar · Super+F pantalla completa"
        echo "  Super+S espacio especial · Ctrl+Super+T fondos · Ctrl+Super+R recargar barra"
        echo
        echo $t"── Terminal ───────────────────────────────────"$n
        echo "  git: gs ga gp gpull gcl  gcom \"msg\"  lazyg \"msg\""
        echo "  archivos: ll la mkcd ff docs dots  z <carpeta>   ·   procesos: k9 <nombre>"
        echo
    end
end
