#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SCRIPT="$SCRIPT_DIR/bin/registry-lift"
TARGET_DIR="${HOME}/.local/bin"
TARGET_LINK="$TARGET_DIR/registry-lift"

mkdir -p "$TARGET_DIR"
ln -sfn "$SOURCE_SCRIPT" "$TARGET_LINK"

cat <<EOF
Installed:
  $TARGET_LINK -> $SOURCE_SCRIPT

Make sure $TARGET_DIR is on your PATH, then run:
  registry-lift

If your shell cannot find it, add this to ~/.zshrc or ~/.bashrc:
  export PATH="$HOME/.local/bin:\$PATH"
EOF
