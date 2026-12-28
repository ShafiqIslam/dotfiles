# Omarchy environment (OMARCHY_PATH + PATH), needed even for non-interactive shells
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# Omarchy defines ga() as a function, and we alias ga in aliases.sh.
# Drop the alias first, or reloading this file (srcbrc) is a syntax error.
unalias ga 2>/dev/null

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source "$OMARCHY_PATH/default/bash/rc"

# Add your own exports, aliases, and functions here.
[ -f "$HOME/.bash/vars.sh" ] && source "$HOME/.bash/vars.sh"
[ -f "$HOME/.bash/functions.sh" ] && source "$HOME/.bash/functions.sh"
[ -f "$HOME/.bash/aliases.sh" ] && source "$HOME/.bash/aliases.sh"
[ -f "$HOME/.bash/autocompletions.sh" ] && source "$HOME/.bash/autocompletions.sh"
[ -f "$HOME/.bash/paths.sh" ] && source "$HOME/.bash/paths.sh"
[ -f "$HOME/.bash/tools.sh" ] && source "$HOME/.bash/tools.sh"
