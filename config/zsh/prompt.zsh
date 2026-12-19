# Invite zsh à deux styles, choisie avec la commande `theme` :
#
#   parrot   ┌─[user@machine]─[~/dossier]
#            └──╼ $
#
#   kali     ┌──(user㉿machine)-[~/dossier]
#            └─$
#
# %n = utilisateur, %m = nom de la machine, %~ = dossier : rien n'est en dur.
setopt prompt_subst
_rice_state="${XDG_CONFIG_HOME:-$HOME/.config}/i3-rice/theme"
_rice_cur=""

_rice_prompt() {
    local t=parrot
    [[ -r $_rice_state ]] && t="$(<$_rice_state)"
    [[ $t == $_rice_cur ]] && return
    _rice_cur=$t
    case $t in
        kali)
            PROMPT=$'%F{green}┌──(%B%F{blue}%n㉿%m%b%F{green})-[%B%F{white}%~%b%F{green}]\n└─%B%(#.%F{red}#.%F{blue}$)%b%f '
            ;;
        *)
            PROMPT=$'%F{red}┌─[%(#.%B%F{red}.%f)%n%b%B%F{yellow}@%F{cyan}%m%b%F{red}]─[%F{green}%~%F{red}]\n└──╼ %B%F{yellow}%(#.#.$)%b%f '
            ;;
    esac
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd _rice_prompt
RPROMPT=$'%(?.. %? %F{red}%B⨯%b%f)'

# theme parrot | theme kali | theme toggle
theme() { "${XDG_CONFIG_HOME:-$HOME/.config}/i3/scripts/theme.sh" "$@"; }
