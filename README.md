# devcli

A command-line coding tool. Tested on Fedora 44 Workstation.

## Syntax

```
devcli <verbs> [objects]
```

## Requirements

- Linux / Unix-like OS with an ANSI-capable terminal
- `g++` with C++17 support
- `bash`
- `git` (only if you clone the repository)

No external libraries are required.

## Download

Clone the repository:

```bash
git clone https://github.com/Peter123gmai/devcli.git
cd devcli
```

Alternatively, download the source as a ZIP: click **Code → Download ZIP** on the
GitHub page and extract it.

> Prebuilt binaries are not published yet. Build from source using the steps below.

## Build

The scripts are not executable by default after cloning. Make `compile.sh`
executable first, then run it from the repository root:

```bash
chmod +x script/compile.sh
./script/compile.sh
```

This compiles `main.cpp` and produces the binary at `bin/devcli`.

If you prefer to compile manually without the script:

```bash
mkdir -p bin
g++ -std=c++17 -Wall -Wextra -O2 -o bin/devcli main.cpp
```

## Install

`install.sh` builds the project and installs the `devcli` binary into
`~/.local/bin` (or `$PREFIX/bin` if `PREFIX` is set).

Make both scripts executable first, then run the installer:

```bash
chmod +x script/compile.sh script/install.sh
./script/install.sh
```

If `~/.local/bin` is not in your `PATH`, add it:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

To install to a different prefix (for example system-wide):

```bash
sudo PREFIX=/usr/local ./script/install.sh
```

## Usage

After installing, `devcli` can be run from anywhere:

```bash
devcli --help
```

Or run the binary directly from the repository root without installing:

```bash
./bin/devcli --help
```

## License

MIT — see [LICENSE](LICENSE).
