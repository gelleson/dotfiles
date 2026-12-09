#!/bin/sh
# Updates the esc pause indicator and space.1..10 keycaps from Spaceman's live
# status and workspace-state.json in one SketchyBar batch call.
# Args: $1 key, $2 pressed, $3 esc, $4 esc_skirt, $5 esc_legend, $6 knob, $7 knob_legend.
KEY=$1 PRESSED=$2 ESC=$3 ESC_SKIRT=$4 ESC_LEGEND=$5 KNOB=$6 KNOB_LEGEND=$7
STATE="$HOME/Library/Application Support/Spaceman/workspace-state.json"
CACHE="${TMPDIR:-/tmp}/sketchybar-spaceman-$(id -u).cache"

STATUS=$(spaceman ctl status 2>/dev/null || true)
STAT=$(stat -f '%m:%z' "$STATE" 2>/dev/null || echo missing)
SIG="$STATUS|$STAT|$*"

if [ "$SENDER" != "forced" ] && [ -f "$CACHE" ] && [ "$(cat "$CACHE" 2>/dev/null)" = "$SIG" ]; then
  exit 0
fi
printf '%s' "$SIG" > "$CACHE"

MODE=$(printf '%s' "$STATUS" | jq -r '.mode // "stopped"' 2>/dev/null)
if [ "$MODE" != "automatic" ]; then
  set -- --set esc label=pause y_offset=-2 icon.color="$KNOB_LEGEND" label.color="$KNOB_LEGEND" \
    background.color="$KNOB" background.shadow.drawing=off
  for sid in 1 2 3 4 5 6 7 8 9 10; do
    set -- "$@" --set "space.$sid" drawing=off
  done
  sketchybar "$@"
  exit 0
fi

ACTIVE=$(printf '%s' "$STATUS" | jq -r '.active_workspaces[]?' 2>/dev/null)

# Extract "<ws>\t<pid>" pairs for tiled and floating windows across workspaces 1..10,
# resolve PID -> bundle ID in one lsappinfo pass, and map to Nerd Font glyphs.
WS_ICONS=$(
  {
    lsappinfo list 2>/dev/null | awk '
      /^[[:space:]]*[0-9]+\)/ { bid="" }
      /bundleID="/ { s=$0; sub(/.*bundleID="/, "", s); sub(/".*/, "", s); bid=s }
      /pid = [0-9]+/ { s=$0; sub(/.*pid = /, "", s); sub(/[^0-9].*/, "", s); if (bid != "") print "P\t" s "\t" bid; bid="" }
    '
    [ -r "$STATE" ] && jq -r '
      (
        (.slots // [])[0:10],
        ((.display_pools // [])[] | (.slots // [])[0:10])
        | to_entries[] | (.key + 1) as $ws
        | .value[] | (.binding.app.pid // .binding.previous.app.pid // empty)
        | "W\t\($ws)\t\(.)"
      ),
      (
        (.floating // [])[],
        ((.display_pools // [])[] | (.floating // [])[])
        | select((.[1] | type) == "number" and .[1] >= 1 and .[1] <= 10)
        | "W\t\(.[1])\t\(.[0].app.pid // empty)"
      )
    ' "$STATE" 2>/dev/null
  } | awk -F'\t' '
    function icon(b) {
      if (b == "com.apple.Safari") return "󰀹"
      if (b == "company.thebrowser.Browser" || b == "company.thebrowser.dia") return "󰖟"
      if (b == "com.google.Chrome") return "󰊯"
      if (b == "com.mitchellh.ghostty" || b == "dev.warp.Warp-Stable" || b == "net.kovidgoyal.kitty" || b == "com.superlogical.rex" || b == "dev.herdr.app") return "󰆍"
      if (b == "dev.zed.Zed") return "󰅩"
      if (b == "dev.kdrag0n.MacVirt") return "󰡨"
      if (b == "ai.omnigent.desktop" || b == "com.openai.codex" || b == "com.t3tools.t3code") return "󰚩"
      if (b == "com.apple.Music") return "󰝚"
      if (b == "com.apple.TV") return "󰔂"
      if (b == "com.sunsama.native-app") return "󰃯"
      if (b == "com.granola.app") return "󰍬"
      if (b == "com.apple.iCal") return "󰃭"
      if (b == "com.valvesoftware.steam.helper") return "󰓓"
      if (b == "games.mapc.app" || b == "com.blobfishgames" || b == "com.cdprojektred.cyberpunk.steam") return "󰊗"
      if (b == "md.obsidian") return "󰠮"
      if (b == "org.keepassxc.keepassxc") return "󰌆"
      return "󰣆"
    }
    $1 == "P" { pid_bid[$2] = $3; next }
    $1 == "W" && $3 != "" {
      g = icon(pid_bid[$3])
      key = $2 SUBSEP g
      if (!(key in seen)) {
        seen[key] = 1
        out[$2] = (out[$2] == "" ? g : out[$2] " " g)
      }
    }
    END {
      for (ws in out) print ws "\t" out[ws]
    }
  '
)

set -- --set esc label=esc y_offset=0 icon.color="$ESC_LEGEND" label.color="$ESC_LEGEND" \
  background.color="$ESC" background.shadow.drawing=on background.shadow.color="$ESC_SKIRT"

for sid in 1 2 3 4 5 6 7 8 9 10; do
  icons=""
  while IFS='	' read -r ws glyphs; do
    [ "$ws" = "$sid" ] && icons=$glyphs && break
  done <<EOF
$WS_ICONS
EOF
  is_active=0
  for a in $ACTIVE; do
    [ "$a" = "$sid" ] && is_active=1 && break
  done
  if [ "$is_active" = 1 ]; then
    set -- "$@" --set "space.$sid" drawing=on label="$sid${icons:+ $icons}" y_offset=-2 \
      background.shadow.drawing=off background.color="$PRESSED"
  elif [ -n "$icons" ]; then
    set -- "$@" --set "space.$sid" drawing=on label="$sid $icons" y_offset=0 \
      background.shadow.drawing=on background.color="$KEY"
  else
    set -- "$@" --set "space.$sid" drawing=off
  fi
done

sketchybar "$@"
