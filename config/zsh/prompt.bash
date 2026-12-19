# Même invite à deux styles pour bash (voir prompt.zsh).
# \u = utilisateur, \h = nom de la machine, \w = dossier.
_rice_state="${XDG_CONFIG_HOME:-$HOME/.config}/i3-rice/theme"
_rice_cur=""

_rice_prompt() {
    local t=parrot
    [ -r "$_rice_state" ] && t="$(cat "$_rice_state")"
    [ "$t" = "$_rice_cur" ] && return
    _rice_cur=$t
    case $t in
        kali)
            PS1='\[\e[0;32m\]┌──(\[\e[1;34m\]\u㉿\h\[\e[0;32m\])-[\[\e[1;37m\]\w\[\e[0;32m\]]\n└─\[\e[1;34m\]\$\[\e[0m\] '
            ;;
        *)
            PS1='\[\e[0;31m\]┌─[\[\e[0m\]\u\[\e[1;33m\]@\[\e[1;96m\]\h\[\e[0;31m\]]─[\[\e[0;32m\]\w\[\e[0;31m\]]\n└──╼ \[\e[1;33m\]\$\[\e[0m\] '
            ;;
    esac
}
case ";${PROMPT_COMMAND:-};" in
    *";_rice_prompt;"*) ;;
    *) PROMPT_COMMAND="_rice_prompt${PROMPT_COMMAND:+;$PROMPT_COMMAND}" ;;
esac

# theme parrot | theme kali | theme toggle
theme() { "${XDG_CONFIG_HOME:-$HOME/.config}/i3/scripts/theme.sh" "$@"; }
