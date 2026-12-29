#!/usr/bin/env bash
# Tools installed with their own install script. Safe to run again.
set -euo pipefail

# Has to run before stow.sh: the installer stops if ~/.sdkman is already there.
if [[ ! -d ~/.sdkman ]]; then
  echo "Installing sdkman..."
  curl -fsSL 'https://get.sdkman.io?rcupdate=false' | bash
fi

# In ~/.local, so npm doesn't need sudo.
echo "Installing cz..."
curl -fsSL https://raw.githubusercontent.com/ShafiqIslam/cz-convention/main/install.sh |
  NPM_CONFIG_PREFIX="$HOME/.local" bash
