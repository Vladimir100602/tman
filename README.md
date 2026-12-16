# tman

Translate and read `man` pages (or piped `--help` output) right in your terminal when native localization is missing.

## Philosophy

`tman` follows the Unix philosophy: do one thing well.
Before relying on machine translation, `tman` checks if your system already has an official localized manual page (such as `man-pages-ru`, `man-pages-de`, etc.). If a native translation exists, `tman` opens it immediately. If no native translation is available (common for modern CLI tools, security utilities, and AUR packages), `tman` translates the English original while preserving CLI flags, system paths, environment variables, and code blocks, then caches the result locally.

## Recommended System Setup

For the best experience, install base documentation and official community translations for your language first:

```bash
# Arch Linux example (Russian localization)
sudo pacman -S man-db man-pages man-pages-ru bat
```

`tman` will automatically use official translations where available and seamlessly translate everything else.

## Dependencies

- `python`
- `man-db`
- `crow-translate`
- `bat` *(optional, for syntax highlighting)*

## Usage

```bash
tman bat                  # Translate man page if native translation is missing
tman 5 pacman.conf        # Translate a specific manual section
tman -l en bat            # Open original English manual directly
tman -l de -e google ls   # Translate into German using Google
tman -f cp                # Force machine translation even if cached/native
tman -q bat               # Quiet mode (no status messages)
tman --no-bat bat         # Use standard less pager without colors
bat --help | tman         # Translate piped command output
tman --list               # List cached translations and total size
tman -c                   # Clear translation cache
```

## Installation

### Manual (Arch Linux)

```bash
git clone git@github.com:Vladimir100602/tman.git
cd tman
sudo install -Dm755 tman /usr/bin/tman
sudo install -Dm644 tman.1 /usr/share/man/man1/tman.1
```

## License

MIT
