-- Personal keybindings. Everything else comes from Omarchy's defaults.
-- See them all: omarchy menu keybindings --print

-- Apps launcher and Omarchy menu, swapped from Omarchy's defaults
o.rebind("SUPER + SPACE", "Apps", { ipc = "omarchy.dock.apps" })
o.rebind("SUPER + ALT + SPACE", "Omarchy menu", { menu = "root" })

-- Browser: go to Chrome if open (SUPER + SHIFT + B opens a new window)
o.bind("SUPER + B", "Browser", "omarchy-launch-or-focus '^google-chrome$' omarchy-launch-browser")
o.rebind("SUPER + SHIFT + B", "Browser", "omarchy-launch-or-focus '^google-chrome$' omarchy-launch-browser")

-- Replaces Universal copy. Copy with CTRL + C, or CTRL + SHIFT + C in terminals
o.rebind("SUPER + C", "VS Code", { launch = "code", focus = "^com.microsoft.VSCode$" })
o.rebind("SUPER + SHIFT + C", "VS Code", { launch = "code", focus = "^com.microsoft.VSCode$" })

-- Replaces ChatGPT, which moves to SUPER + SHIFT + ALT + A
o.rebind("SUPER + SHIFT + A", "Activity", { tui = "btop", focus = true })

-- Replaces Grok
o.rebind("SUPER + SHIFT + ALT + A", "ChatGPT", { webapp = "https://chatgpt.com" })

-- Herdr replaces the plain terminal, so its own shortcut isn't needed
o.rebind("SUPER + RETURN", "Herdr", { omarchy = "terminal-herdr" })
hl.unbind("SUPER + CTRL + RETURN")

-- No tmux
hl.unbind("SUPER + ALT + RETURN")
hl.unbind("SUPER + ALT + K")

-- Music player and Spotify, swapped from Omarchy's defaults
o.rebind("SUPER + SHIFT + M", "Music TUI", { tui = "cliamp", focus = true })
o.rebind("SUPER + SHIFT + ALT + M", "Spotify", { omarchy = "spotify", focus = true })

-- Terminal apps. Docker (SUPER + SHIFT + D) comes from Omarchy once lazydocker is installed
o.bind("SUPER + SHIFT + K", "Kubernetes", { tui = "k9s", focus = true })
-- Replaces Google Maps
o.rebind("SUPER + SHIFT + S", "Database", { tui = "lazysql", focus = true })
-- Replaces Google Photos
o.rebind("SUPER + SHIFT + P", "Posting", { tui = "posting", focus = true })

-- Files with hidden files. SUPER + SHIFT + F opens it as normal, adding ALT opens the current folder
-- It has no setting for them, but shows them when opened on a dotfile
o.bind("SUPER + CTRL + SHIFT + F", "File manager (hidden files)", { launch = "folio ~/.bashrc" })

-- Omawrite is uninstalled
hl.unbind("SUPER + SHIFT + W")
