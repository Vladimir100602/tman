complete -c tman -w man
complete -c tman -s l -l lang -d "Target language code" -x
complete -c tman -s e -l engine -d "Translation engine" -xa "yandex google deepl bing"
complete -c tman -s f -l force -d "Force machine translation"
complete -c tman -s q -l quiet -d "Suppress status messages"
complete -c tman -l no-bat -d "Disable bat syntax highlighting"
complete -c tman -s c -l clear -d "Clear translation cache"
complete -c tman -l list -d "List cached translations"
complete -c tman -s h -l help -d "Show help"
complete -c tman -s v -l version -d "Show version"
