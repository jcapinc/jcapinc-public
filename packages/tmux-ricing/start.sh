#!/usr/bin/env bash
set -euo pipefail

SESSION_NAME="${1:-forge}"
PROJECT_DIR="${2:-$PWD}"

if ! command -v tmux >/dev/null 2>&1; then
  echo "Error: tmux is not installed."
  exit 1
fi

if [[ ! -d "$PROJECT_DIR" ]]; then
  echo "Error: project directory does not exist: $PROJECT_DIR"
  exit 1
fi

# Start server early so we can source config even when detached.
tmux start-server

# Prefer config from XDG path; fall back to legacy path.
if [[ -f "$HOME/.config/tmux/tmux.conf" ]]; then
  tmux source-file "$HOME/.config/tmux/tmux.conf" || true
elif [[ -f "$HOME/.tmux.conf" ]]; then
  tmux source-file "$HOME/.tmux.conf" || true
fi

if ! tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
  tmux new-session -d -s "$SESSION_NAME" -n editor -c "$PROJECT_DIR"

  # Window 1: editor workspace
  tmux send-keys -t "$SESSION_NAME:editor" "clear" C-m
  tmux split-window -v -t "$SESSION_NAME:editor" -c "$PROJECT_DIR"
  tmux resize-pane -t "$SESSION_NAME:editor.1" -y 28

  # Window 2: server/logs
  tmux new-window -t "$SESSION_NAME" -n server -c "$PROJECT_DIR"
  tmux send-keys -t "$SESSION_NAME:server" "clear" C-m
  tmux split-window -h -t "$SESSION_NAME:server" -c "$PROJECT_DIR"

  # Window 3: git + scratch
  tmux new-window -t "$SESSION_NAME" -n git -c "$PROJECT_DIR"
  tmux send-keys -t "$SESSION_NAME:git" "git status --short --branch || true" C-m

  # Window 4: shell playground
  tmux new-window -t "$SESSION_NAME" -n shell -c "$PROJECT_DIR"

  tmux select-window -t "$SESSION_NAME:editor"
  tmux select-pane -t "$SESSION_NAME:editor.1"
fi

if [[ -n "${TMUX:-}" ]]; then
  tmux switch-client -t "$SESSION_NAME"
else
  tmux attach-session -t "$SESSION_NAME"
fi
