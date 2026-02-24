# tmux-ricing

Fast path to a polished tmux setup with a practical startup layout.

## What you get
- Opinionated `tmux.conf` with:
- `Ctrl+b` prefix
  - Vim-style pane navigation and copy mode
  - Better splitting behavior in current directory
  - Mouse support, truecolor support, nicer status bar
- One-shot installer with safe backups
- `start.sh` that creates a useful 4-window session automatically

## Install
```bash
cd /mnt/c/Users/jeffs/Projects/tmux-ricing
chmod +x install.sh start.sh
./install.sh
```

## Start a session
```bash
# Use current dir, default session name "forge"
./start.sh

# Custom session name
./start.sh mysession

# Custom session and project dir
./start.sh mysession /path/to/project
```

## Daily keybinds
- Prefix: `Ctrl+b`
- Reload config: `Prefix + r`
- Split horizontally: `Prefix + |`
- Split vertically: `Prefix + -`
- New window in current path: `Prefix + c`
- Move panes: `Prefix + h/j/k/l`
- Resize panes: `Prefix + H/J/K/L`
- Previous/next window: `Alt+Left` / `Alt+Right`

## Optional next-level ricing
If you want plugin-powered visuals and extras, add TPM plugins to `tmux.conf` later:
- `tmux-plugins/tpm`
- `tmux-plugins/tmux-sensible`
- `tmux-plugins/tmux-resurrect`
- `tmux-plugins/tmux-continuum`
- `christoomey/vim-tmux-navigator`

Then install TPM and press `Prefix + I` inside tmux.
