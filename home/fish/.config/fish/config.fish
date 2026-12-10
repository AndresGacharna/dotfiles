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

    function ayuda -d "lista los atajos de esta config"
        echo "git:     gs ga gp gpush gpull gcl  gcom <msg>  lazyg <msg>"
        echo "archivos: ll la mkcd <dir> ff <nombre> docs dots  z <dir>"
        echo "procesos: k9 <nombre>"
        echo "dotfiles: ~/dotfiles/sync.sh [\"mensaje\"]"
    end
end
