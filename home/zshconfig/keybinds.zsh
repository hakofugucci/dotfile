# Created by newuser for 5.9.2
zmodload zsh/terminfo
bindkey -e
typeset -g -A key
autoload -U history-search-end
zle -N history-beginning-search-backward-end history-search-end
zle -N history-beginning-search-forward-end history-search-end
zle_highlight+=(paste:underline)
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line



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
