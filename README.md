# kanyesay

[![CI](https://github.com/kleinpanic/kanyesay/actions/workflows/ci.yml/badge.svg)](https://github.com/kleinpanic/kanyesay/actions/workflows/ci.yml)

`kanyesay` is a fun, configurable Bash command-line program that shows Kanye West quotes in a speech bubble above ASCII art of Kanye, cowsay-style. It fetches a random quote from the [kanye.rest](https://kanye.rest) API, or shows your own text.

## Features

- Random Kanye West quotes from `https://api.kanye.rest/`.
- Your own message instead of a quote.
- Adjustable wrap width and thought-bubble characters.
- Three ASCII art Kanyes to choose from.
- Settings saved in `~/.config/kanyesay/config.conf`.
- Optional global install to `/usr/local/bin/kanyesay`.

## Requirements

- Bash
- `curl` and `jq` (only needed to fetch random quotes; `-c` works without them)
- `fold`, `awk`, `sort` and `seq` (standard on Linux)

## Installation

Run it straight from the repo:

```bash
git clone https://github.com/kleinpanic/kanyesay.git
cd kanyesay
./kanyesay.sh
```

Or install it globally:

```bash
./kanyesay.sh --install
```

This asks you to choose:

1. **Continue** - checks for `curl` and `jq`, installs any that are missing with `apt`, `yum` or `pacman` (uses `sudo`), then copies the script to `/usr/local/bin/kanyesay`.
2. **Cancel** - exits without installing.
3. **Dependency check only** - reports whether `curl` and `jq` are installed, then exits.

## Usage

```bash
kanyesay [options] [message]
```

With no message, `kanyesay` fetches a random quote. Any words left after the options are shown as the message, the same as `-c`.

### Options

- `-W <width>` : Wrap width for the speech bubble (default from config, otherwise 40). Must be a positive whole number.
- `-t <characters>` : Thought-bubble characters (default from config, otherwise `(@)`).
- `-c <message>` : Show a custom message instead of a random quote.
- `-C` : Save the current wrap width, thought bubble and Kanye choice to the config file as the new defaults.
- `-s` : Kanye selection mode: shows the three ASCII arts and saves the one you pick (1, 2 or 3).
- `-i`, `--install` : Install `kanyesay` globally (see above).
- `-h` : Show help.

If the quote API can't be reached or returns no quote, `kanyesay` prints an error and exits with status 1.

### Examples

```bash
# A random quote, wrapped at 50 characters
kanyesay -W 50

# Your own message with a different thought bubble
kanyesay -c "Stay humble, stay hungry." -t "(o)"

# Same thing, message as plain arguments
kanyesay -t "(o)" Stay humble, stay hungry.

# Save new defaults
kanyesay -W 60 -t "(*)" -C

# Pick a different Kanye
kanyesay -s
```

## Configuration file

`~/.config/kanyesay/config.conf` is created on first run. It holds one `key=value` per line; values may be wrapped in quotes.

```ini
wrap_width=50
thought_bubble=(@)
selected_kanye=1
```

## Development

CI runs `bash -n`, ShellCheck and `tests/offline.sh`, which tests the offline paths with a temporary `HOME` and never calls the quote API. Run it locally with:

```bash
shellcheck kanyesay.sh tests/offline.sh
bash tests/offline.sh
```

## License

MIT. See [LICENSE](LICENSE).
