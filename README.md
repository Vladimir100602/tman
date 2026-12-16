# tman

Translate and read `man` pages right in your terminal with local caching and syntax highlighting.

## Features

- Translates full `man` pages into your system locale (or any specified language)
- Splits large manuals safely to avoid translation API limits
- Caches translated pages locally in `~/.cache/tman/` for instant subsequent access
- Supports multiple engines (`yandex`, `google`, `deepl`, `bing`) via `crow-translate`
- Syntax highlighting via `bat` (with automatic fallback to `less`)
- Shell completions for `fish`, `bash`, and `zsh`

## Dependencies

- `man-db`
- `crow-translate`
- `bat` *(optional, for syntax highlighting)*

## Usage

```bash
tman bat                  # Translate and view man page for bat
tman -l ru -e google ls   # Translate into Russian using Google
tman -f bat               # Force re-translation
tman -c                   # Clear translation cache
```

## License

MIT

## Installation

### Manual (Arch Linux)

```bash
git clone git@github.com:Vladimir100602/tman.git
cd tman
sudo install -Dm755 tman /usr/bin/tman
sudo install -Dm644 tman.1 /usr/share/man/man1/tman.1
```
