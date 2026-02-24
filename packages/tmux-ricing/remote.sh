#!/usr/bin/env bash
set -euo pipefail

# Bootstrap installer meant for:
# eval "$(curl -fsSL <raw-github-url-to-remote.sh>)"
#
# Optional overrides:
#   TMUX_RICING_GH_OWNER (default: jcapinc)
#   TMUX_RICING_GH_REPO  (default: jcapinc-public)
#   TMUX_RICING_GH_REF   (default: main)
#   TMUX_RICING_SUBDIR   (default: packages/tmux-ricing)

GH_OWNER="${TMUX_RICING_GH_OWNER:-jcapinc}"
GH_REPO="${TMUX_RICING_GH_REPO:-jcapinc-public}"
GH_REF="${TMUX_RICING_GH_REF:-main}"
SUBDIR="${TMUX_RICING_SUBDIR:-packages/tmux-ricing}"

if ! command -v curl >/dev/null 2>&1; then
  echo "Error: curl is required."
  exit 1
fi

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

RAW_BASE="https://raw.githubusercontent.com/${GH_OWNER}/${GH_REPO}/${GH_REF}/${SUBDIR}"

echo "Fetching tmux-ricing installer from ${GH_OWNER}/${GH_REPO}@${GH_REF}..."
curl -fsSL "${RAW_BASE}/install.sh" -o "${TMP_DIR}/install.sh"
curl -fsSL "${RAW_BASE}/tmux.conf" -o "${TMP_DIR}/tmux.conf"
curl -fsSL "${RAW_BASE}/start.sh" -o "${TMP_DIR}/start.sh"

chmod +x "${TMP_DIR}/install.sh" "${TMP_DIR}/start.sh"

"${TMP_DIR}/install.sh"
