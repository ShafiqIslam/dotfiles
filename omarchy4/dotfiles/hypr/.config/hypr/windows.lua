-- Open each app on its own workspace.
-- Find an app's class with: hyprctl clients

-- 1: Activity. Omarchy floats btop, so tile it instead
o.window("org.omarchy.btop", { tag = "-floating-window" })
o.window("org.omarchy.btop", { workspace = "1", tile = true })

-- 2: Herdr
o.window("org.omarchy.herdr", { workspace = "2" })

-- 3: VS Code
o.window("com.microsoft.VSCode", { workspace = "3" })

-- 4: Browsers (web apps like ChatGPT have their own class, so they stay put)
o.window("(google-chrome|brave-browser)", { workspace = "4" })

-- 5: Database
o.window("org.omarchy.lazysql", { workspace = "5" })

-- 6: Docker and Kubernetes
o.window("org.omarchy.(omarchy-launch-docker-tui|lazydocker|k9s)", { workspace = "6" })

-- 7: Posting
o.window("org.omarchy.posting", { workspace = "7" })

-- 10: Files. Only the app itself, not open/save dialogs
o.window("^folio$", { workspace = "10" })
