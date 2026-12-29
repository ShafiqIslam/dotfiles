#!/usr/bin/env bash
# Removes unwanted default apps and installs ours. Safe to run again.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

echo "== Remove default apps"
omarchy pkg drop $(<remove.txt)

echo "== pacman"
omarchy pkg add $(<pacman.txt)

echo "== AUR"
omarchy pkg aur add $(<aur.txt)

echo "== uv"
for tool in $(<uv.txt); do
  uv tool install "$tool"
done

echo "== curl"
./curl.sh

# Last, since it is a big download. If it fails, the rest of the setup goes on.
echo "== Android"
./android.sh || echo "Android setup failed. Run packages/android.sh again later."
