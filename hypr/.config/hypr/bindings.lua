-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Replace the default Obsidian and Omawrite shortcuts.
hl.unbind("SUPER + SHIFT + O")
o.bind("SUPER + SHIFT + O", "Omawrite", { launch = "omawrite" })

hl.unbind("SUPER + SHIFT + W")
o.bind("SUPER + SHIFT + W", "WhatsApp", { webapp = "https://web.whatsapp.com/", focus = true })

hl.unbind("SUPER + SHIFT + ALT + G")

-- Remove the Tmux and Herdr TUI shortcuts; Super+Shift+H opens the Herdr app.
hl.unbind("SUPER + ALT + RETURN")
hl.unbind("SUPER + ALT + K")

hl.unbind("SUPER + CTRL + RETURN")
o.bind("SUPER + SHIFT + H", "Herdr", { launch = "herdr-app", focus = "^herdr-app$" })
o.window("^herdr-app$", { fullscreen = true })
-- Tag Herdr as a terminal so Super+C/V send Ctrl+Shift+C/V instead of Ctrl+C/V.
o.window("^herdr-app$", { tag = "+terminal" })

-- Keep the default Super+Shift+T activity monitor shortcut.
hl.unbind("SUPER + CTRL + T")

-- Launch Sonora instead of Spotify.
o.rebind("SUPER + SHIFT + S", "Sonora", { launch = "sonora" })

hl.unbind("SUPER + SHIFT + M")
o.bind("SUPER + SHIFT + M", "Betterbird", { launch = "betterbird" })

-- Make the default agent easier to launch.
hl.unbind("SUPER + SHIFT + CTRL + A")
o.rebind("SUPER + A", "Agent", "omarchy-agent --pick --app-id=org.omarchy.claude")

-- Use F9 as the only dictation shortcut: press to start, press again to stop.
hl.unbind("ALT + Alt_R")
hl.unbind("ISO_Level3_Shift")
hl.unbind("ALT + SPACE")
hl.unbind("SUPER + CTRL + X")
if o.dictation_installed and o.dictation_installed() then
  o.rebind("F9", "Toggle dictation", "omarchy-dictation toggle")
end

-- Open Claude Desktop instead of the ChatGPT web app.
o.rebind("SUPER + SHIFT + A", "Claude", { launch = "claude-desktop", focus = "^com\\.anthropic\\.Claude$" })
o.bind("SUPER + CTRL + M", "Makase", { panel = "io.github.itsthecsguy.makase" }) -- makase:18f0a49877ddf08ca506.0

-- Open Recto, or go to its window if it is already open.
o.bind("SUPER + SHIFT + R", "Recto", { launch = "recto", focus = "^recto$" })

-- flea --default: begin. Written by `flea --default`; `flea --default off` removes the block whole.
do
  local rebind = o.rebind or function(keys, ...) hl.unbind(keys) o.bind(keys, ...) end
  rebind("SUPER + SHIFT + F", "File manager", { launch = 'flea --gui' })
  rebind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
end
-- flea --default: end.

-- flea --picker: begin. Written by `flea --picker`; `flea --picker off` removes the block whole.
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
-- flea --picker: end.
