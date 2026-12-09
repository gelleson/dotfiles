# Homebrew packages, installed by `brew bundle --file ~/.dotfiles/Brewfile`.
# bootstrap.sh runs this for you.
#
# Keep this file SMALL. mise is still the source for every CLI tool and
# language runtime — see home/.config/mise/config.toml. Only two things belong
# here:
#
#   1. casks, which mise has no concept of
#   2. formulae mise's registry genuinely lacks
#
# Anything that resolves under `mise registry` goes in the mise config instead,
# so it stays version-pinned per project.

# --- formulae ---------------------------------------------------------------
# Shell-script UI widgets, used by prompts and scratch scripts. Absent from
# mise's registry; came from zerobrew until that was dropped for Homebrew.
brew "gum"

# Local proxy that exposes Gemini CLI / Codex / Claude Code / Qwen as an API
# on :8317. Not in mise's registry. Config: ~/.cli-proxy-api/config.yaml
# (untracked — holds provider credentials). `brew services start cliproxyapi`.
brew "cliproxyapi"

# Roaming SSH that survives sleep and IP changes. Not in mise's registry.
# Needs mosh-server on the remote too, and UDP 60000-61000 open.
brew "mosh"

# PlanetScale database CLI. Not in mise's registry; homebrew-core has it.
brew "pscale"

# Two-way file sync: interview prep repo <-> Obsidian vault in iCloud.
# mise's `unison` is the unisonweb language, not this tool.
brew "unison"

# Local LLM runtime. In mise's registry too, but only as a bare binary —
# Homebrew ships the launchd plist, so the server can run as a background
# service: `brew services start ollama`. Models live in ~/.ollama (untracked).
brew "ollama"

# Graphviz dot renderer for computing graphs. Absent from the mise registry.
brew "graphviz"

# --- casks ------------------------------------------------------------------
# These are the reason Homebrew is here at all. Both were previously manual
# .dmg installs that a rebuild silently skipped, documented in the README as
# "not reproducible" — declaring them here is what closes that gap.

# Docker daemon. First launch installs a privileged helper, so a fresh machine
# still needs one `open -a OrbStack` after bundling. Paid for commercial use.
cask "orbstack"

# Spaceman by Anomaly: native macOS tiling window manager built around stable
# logical windows. Config: home/Library/Application Support/Spaceman/config.toml
# (Spaceman follows symlinks when saving from Settings or CLI). Needs an
# Accessibility grant and Launch at Login on a fresh install. Use the
# anomalyco/tap cask — bare `spaceman` is an unrelated menu-bar Spaces app.
tap "anomalyco/tap"
cask "anomalyco/tap/spaceman", trusted: true

# Status bar that replaces the macOS menu bar, styled after the NuPhy Kick75.
# Config: home/.config/sketchybar/. Started by a repo LaunchAgent
# (local.sketchybar.plist), not a brew service. Needs "Automatically hide and show the menu bar" set to Always.
tap "felixkratz/formulae"
brew "felixkratz/formulae/sketchybar", trusted: true

# Tailscale VPN — the standalone build, not the App Store one. Ships the menu
# bar app AND the `tailscale` CLI at /usr/local/bin. Installs a pkg, so a
# fresh machine needs an interactive `sudo` password during bundling, plus one
# login to the tailnet afterwards.
cask "tailscale-app"

# Spaced-repetition flashcards for interview prep (~/codes/namespaces/interview/prep).
# Cards arrive through the AnkiConnect add-on (code 2055492159), installed from
# inside Anki (Tools -> Add-ons), so a fresh machine needs that step plus one
# AnkiWeb login.
cask "anki"

# Chrome: portal.imei.gov.kz / NCALayer login works more reliably than Safari with wss://127.0.0.1.
cask "google-chrome"

# Display tuning for the 4K Mi Monitor. HDR stays off: on this 400-nit panel it
# greys out SDR blacks at 90-100% brightness. With HDR off, software contrast
# stays at 0; the old +0.1 only made up for HDR and crushes shadows in SDR. The
# Pro sharpen filter was tried and looked worse. Settings live in the app's own
# prefs, so a fresh machine needs:
#   betterdisplaycli set --name="Mi Monitor" --contrast=0 --hdr=off
# The 1440p AOC Q27B35S3 runs 2560x1440 HiDPI at 120Hz (5K supersampled), so
# text stays smooth with font smoothing off, matching the Mi:
#   betterdisplaycli set --name=Q27B35S3 --displayModeNumber=113
cask "betterdisplay"

# Zed editor. Not in mise's registry. The cask also links the `zed` CLI into
# /opt/homebrew/bin and generates shell completions. Self-updates in place.
cask "zed"

cask "obsidian"

# Godot Engine (standard GDScript build). In mise's registry too (aqua), but
# that only unpacks a CLI binary inside mise's data dir — the cask installs
# /Applications/Godot.app and links the `godot` CLI into /opt/homebrew/bin.
cask "godot"

# Omnigent desktop app (omnigent-ai/omnigent). arm64 only; unversioned download,
# so it self-updates. The CLI comes from mise (pipx:omnigent), not this tap's
# formula, which has no bottles and compiles via rust+llvm.
tap "omnigent-ai/tap"
cask "omnigent-ai/tap/omnigent-desktop", trusted: true

# Network scanner. Not in mise's registry.
brew "nmap"

# adb / fastboot. Not in mise's registry (android-sdk there is the full SDK).
cask "android-platform-tools"
