#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_CONF="$SCRIPT_DIR/tmux.conf"
TARGET_DIR="${HOME}/.config/tmux"
TARGET_CONF="${TARGET_DIR}/tmux.conf"
LEGACY_CONF="${HOME}/.tmux.conf"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"

if ! command -v tmux >/dev/null 2>&1; then
  echo "Error: tmux is not installed."
  echo "Install tmux first (Ubuntu/Debian: sudo apt install tmux)."
  exit 1
fi

mkdir -p "$TARGET_DIR"

if [[ -f "$TARGET_CONF" ]]; then
  cp "$TARGET_CONF" "${TARGET_CONF}.bak.${TIMESTAMP}"
  echo "Backed up existing $TARGET_CONF"
fi

cp "$SOURCE_CONF" "$TARGET_CONF"
echo "Installed config to $TARGET_CONF"

if [[ -L "$LEGACY_CONF" || -f "$LEGACY_CONF" ]]; then
  cp "$LEGACY_CONF" "${LEGACY_CONF}.bak.${TIMESTAMP}"
  rm -f "$LEGACY_CONF"
  echo "Backed up existing $LEGACY_CONF"
fi

ln -s "$TARGET_CONF" "$LEGACY_CONF"
echo "Linked $LEGACY_CONF -> $TARGET_CONF"

echo "Done. Start tmux with: $SCRIPT_DIR/start.sh"
