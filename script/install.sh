#!/usr/bin/env bash
set -euo pipefail

# Build and install devcli into $PREFIX/bin (default: ~/.local/bin)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

PREFIX="${PREFIX:-$HOME/.local}"
BIN_DIR="$PREFIX/bin"
BIN_SRC="$REPO_DIR/bin/devcli"
BIN_DST="$BIN_DIR/devcli"

# Build first (produces $REPO_DIR/bin/devcli)
bash "$SCRIPT_DIR/compile.sh"

if [ ! -f "$BIN_SRC" ]; then
    echo "ERROR: build finished but '$BIN_SRC' was not found." >&2
    exit 1
fi

install -d "$BIN_DIR"
install -m 0755 "$BIN_SRC" "$BIN_DST"

echo "Installed devcli to $BIN_DST"

case ":$PATH:" in
    *":$BIN_DIR:"*)
        ;;
    *)
        echo
        echo "NOTE: $BIN_DIR is not in your PATH."
        echo "Add it by appending this line to ~/.bashrc:"
        echo "    export PATH=\"$BIN_DIR:\$PATH\""
        echo "Then reload your shell: source ~/.bashrc"
        ;;
esac
