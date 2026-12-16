_tman() {
    local cur prev opts
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    opts="-l --lang -e --engine -f --force -c --clear -h --help -v --version"

    if [[ "$prev" == "-e" || "$prev" == "--engine" ]]; then
        COMPREPLY=( $(compgen -W "yandex google deepl bing" -- "$cur") )
        return 0
    fi

    if [[ "$cur" == -* ]]; then
        COMPREPLY=( $(compgen -W "$opts" -- "$cur") )
        return 0
    fi

    COMPREPLY=( $(compgen -c -- "$cur") )
}
complete -F _tman tman
