# Created by newuser for 5.9.2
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

    local tpl="$DOTFILES/templates/cpp"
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

