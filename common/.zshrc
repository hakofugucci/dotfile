# Created by newuser for 5.9.2
# ---------- keybinds ---------- 
zmodload zsh/terminfo
bindkey -e
typeset -g -A key
autoload -U history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
zle_highlight+=(paste:underline)




key[Home]="${terminfo[khome]}"
key[End]="${terminfo[kend]}"
key[Insert]="${terminfo[kich1]}"
key[Backspace]="${terminfo[kbs]}"
key[Delete]="${terminfo[kdch1]}"
key[Up]="${terminfo[kcuu1]}"
key[Down]="${terminfo[kcud1]}"
key[Left]="${terminfo[kcub1]}"
key[Right]="${terminfo[kcuf1]}"
key[PageUp]="${terminfo[kpp]}"
key[PageDown]="${terminfo[knp]}"
key[Shift-Tab]="${terminfo[kcbt]}"

[[ -n "${key[Home]}" ]]      && bindkey -- "${key[Home]}"      beginning-of-line
[[ -n "${key[End]}" ]]       && bindkey -- "${key[End]}"       end-of-line
[[ -n "${key[Insert]}" ]]    && bindkey -- "${key[Insert]}"    overwrite-mode
[[ -n "${key[Backspace]}" ]] && bindkey -- "${key[Backspace]}" backward-delete-char
[[ -n "${key[Delete]}" ]]    && bindkey -- "${key[Delete]}"    delete-char
[[ -n "${key[Left]}" ]]      && bindkey -- "${key[Left]}"      backward-char
[[ -n "${key[Right]}" ]]     && bindkey -- "${key[Right]}"     forward-char
[[ -n "${key[Shift-Tab]}" ]] && bindkey -- "${key[Shift-Tab]}" reverse-menu-complete
[[ -n "${key[Up]}" ]]        && bindkey -- "${key[Up]}"        history-beginning-search-backward-end
[[ -n "${key[Down]}" ]]      && bindkey -- "${key[Down]}"      history-beginning-search-forward-end # 単語移動
bindkey '^[[1;5C' forward-word   # Ctrl+→ (Linux)
bindkey '^[[1;5D' backward-word  # Ctrl+←
bindkey '^[[1;3C' forward-word   # Option/Alt+→ (Mac)
bindkey '^[[1;3D' backward-word  # Option/Alt+←
bindkey '^[b' backward-word      # Option+←がESC bで来る端末向け
bindkey '^[f' forward-word
# アプリケーション状態を指定
if (( ${+terminfo[smkx]} && ${+terminfo[rmkx]} )); then
    autoload -Uz add-zle-hook-widget
    function zle_application_mode_start { echoti smkx }
    function zle_application_mode_stop { echoti rmkx }
    add-zle-hook-widget -Uz zle-line-init zle_application_mode_start
    add-zle-hook-widget -Uz zle-line-finish zle_application_mode_stop
fi

# ---------- opt ----------
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS
setopt auto_pushd
setopt HIST_REDUCE_BLANKS


export EDITOR=nvim
export VISUAL=nvim
# ------------ function ------------
export LG_CONFIG_FILE="$HOME/.config/lazygit/config.yml"
export DOTFILES="$HOME/dotfile"

# newcpp <name>
function newcpp() {
    if (( $# != 1 )); then
        echo "usage: newcpp NAME"
        return 1
    fi

    local proj="$1"
    if [[ ! $proj =~ '^[A-Za-z0-9_-]+$' ]]; then
        echo "invalid name: use letters, digits, _ and -"
        return 1
    fi

    local tpl="$DOTFILES/common/_templates/cpp"
    local dest="$HOME/dev/cpp/$proj"

    [[ -d $tpl ]]  || { echo "template not found: $tpl"; return 1 }
    [[ -e $dest ]] && { echo "already exists: $dest"; return 1 }

    cp -R "$tpl" "$dest" || return 1
    direnv allow "$dest" >/dev/null
    builtin cd -- "$dest" || return 1

    local content="$(<CMakeLists.txt)"
    print -r -- "${content//@NAME@/$proj}" > CMakeLists.txt || return 1

    git init -q
    git add .
    nix flake lock || return 1
    git add flake.lock
    git commit -qm "initial commit"
    nix develop -c cmake --preset debug \
        && nix develop -c cmake --build --preset debug \
        && echo "ok: ./build/debug/$proj"
}

# custom yazi
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [[ -n $cwd && $cwd != $PWD && -d $cwd ]] && builtin cd -- "$cwd"
    rm -f -- "$tmp"
}

# intro: hobby
function intro() {
    local name="${1:-banner}"
    local effects=(decrypt beams slide wipe rain)
    local picks=(matrix pipes bonsai aquarium lava genact train fortune)

    case $name in
        banner)
            clear
            figlet "$(whoami)" | lolcat
            echo
            fastfetch --pipe false | tte ${effects[RANDOM % ${#effects} + 1]}
            ;;
        quick)
            figlet "$(whoami)" | lolcat
            fastfetch
            ;;
        matrix)   cmatrix -C blue -b ;;
        aquarium) asciiquarium ;;
        genact)   genact ;;
        train)    sl ;;
        random)   intro ${picks[RANDOM % ${#picks} + 1]} ;;
        list)     echo "banner  quick  matrix  aquarium  genact  train   random" ;;
        *)        echo "使い方: intro [banner|quick|matrix|aquarium|genact|train|random|list]" ;;
    esac
}
# intro
if [[ -o interactive && -z $NVIM && -z $TMUX ]]; then
    fastfetch
fi

