#!/usr/bin/env bash
# Links every folder in dotfiles/ into the home folder.
# Files already there are saved in ~/.dotfiles-backup first. Safe to run again.
set -euo pipefail

dotfiles=$(cd "$(dirname "${BASH_SOURCE[0]}")/../dotfiles" && pwd)
backup=$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)

# Real folders for apps that write their own files next to our config, so
# those files don't end up in the repo.
mkdir -p ~/.local/{bin,share/applications} ~/.config/{hypr,git,herdr,owe,lazysql,posting,yazi,omarchy/{branding,icons/papercraft},Code/User}
mkdir -p -m 700 ~/.ssh

cd "$dotfiles"
for package in */; do
  package=${package%/}

  # sdkman refuses to install into an existing folder, so it has to come first.
  if [[ $package == sdkman && ! -d ~/.sdkman ]]; then
    echo "Skipping sdkman: not installed yet"
    continue
  fi

  while IFS= read -r file; do
    target=$HOME/$file
    source=$dotfiles/$package/$file
    [[ -e $target ]] || continue
    [[ $(readlink -f "$target") == "$source" ]] && continue

    echo "Saving your current ~/$file"
    mkdir -p "$backup/$(dirname "$file")"
    cp -a "$target" "$backup/$file"
    # Replaces the file with the link in one step, so it is never missing.
    ln -sfr "$source" "$target"
  done < <(cd "$package" && find . -type f \
    ! -name '*.stock' ! -name '*.bk' ! -name '*.tmp' \
    ! -name .stow-local-ignore ! -name known_hosts -printf '%P\n')

  echo "Linking $package"
  stow -t ~ "$package"
done
