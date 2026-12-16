#compdef tman

_tman() {
    _arguments -s \
        "(-l --lang)"{-l,--lang}"[Target language code]:language:" \
        "(-e --engine)"{-e,--engine}"[Translation engine]:engine:(yandex google deepl bing)" \
        "(-f --force)"{-f,--force}"[Force re-translation]" \
        "(-c --clear)"{-c,--clear}"[Clear translation cache]" \
        "(-h --help)"{-h,--help}"[Show help]" \
        "(-v --version)"{-v,--version}"[Show version]" \
        "*:manual page:_man"
}

_tman "$@"
