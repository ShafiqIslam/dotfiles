#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

# Omarchy choices that live in ~/.local/state, so they can't be stowed.
omarchy default editor nvim

# Plain icons for Herdr and VS Code, in the dock only. Copied, because Omarchy
# does not hide linked launchers from the Apps screen.
cp ../system/dock/*.desktop ~/.local/share/applications/

# Dock apps, in order. This is in shell.json, which Omarchy writes to itself.
omarchy dock pinned "Activity Monitor" org.omarchy.herdr com.microsoft.VSCode omarchy-browser \
  lazysql k9s posting folio omacalc cliamp "Game Vibes"

# Draw the icons from ~/.config/omarchy/icons
omarchy-theme-set-icons

# Moving wallpaper. It pauses on battery, see dotfiles/owe
omarchy theme bg set /usr/share/omarchy/themes/ethereal/backgrounds/loops/1-cosmic.mp4
