#!/usr/bin/env bash
# Sets up a new Omarchy 4 PC: apps, configs and defaults. Safe to run again.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

# Apps come first: stow.sh needs stow, and sdkman has to be installed before
# its config is linked.
../packages/install.sh
./stow.sh
./defaults.sh

echo
echo "Done. Log out and back in."
echo "By hand: ~/.config/secrets/lazysql.env, your SSH keys, and the login logo."
