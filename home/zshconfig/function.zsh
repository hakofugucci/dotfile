# Created by newuser for 5.9.2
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

    mkdir -p "${dest:h}"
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

# mkdir and cd
function mkcd() {
    mkdir -p "$1" && cd "$1"
}
# use sudo (double Esc)
    sudo-command-line() {
      [[ -z $BUFFER ]] && zle up-history
      if [[ $BUFFER == sudo\ * ]]; then
        LBUFFER="${LBUFFER#sudo }"
      else
        LBUFFER="sudo $LBUFFER"
      fi
    }
    zle -N sudo-command-line
    bindkey "\e\e" sudo-command-line

# intro
if [[ -o interactive && -z $NVIM && -z $TMUX ]]; then
    fastfetch
fi

