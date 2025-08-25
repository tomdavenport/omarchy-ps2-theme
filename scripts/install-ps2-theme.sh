#!/usr/bin/env bash
set -euo pipefail

# === PS2 THEME FOR OMARCHY (HYPRLAND) ===
# Creates a PS2-styled theme and symlinks it into your existing setup.
# Safe: only touches ~/.config. Re-runnable.

THEME_ROOT="$HOME/.config/omarchy/themes/ps2"
mkdir -p "$THEME_ROOT"/{hypr,waybar,rofi,swaync,wlogout,wallpapers}

echo "[1/6] Installing required packages (Wayland stack add-ons + fonts + ImageMagick)..."
sudo pacman -S --needed --noconfirm waybar rofi-wayland hyprpaper swaync wlogout imagemagick \
  noto-fonts noto-fonts-emoji ttf-inter ttf-rajdhani papirus-icon-theme jq playerctl grim slurp wl-clipboard

# -------- Colors (shared palette) --------
cat > "$THEME_ROOT/hypr/ps2.colors.conf" <<'EOF'
# PS2 palette
# Core blacks & blues
$ps2-bg-0 = rgb(5,9,21)        # #050915
$ps2-bg-1 = rgb(10,15,30)      # #0A0F1E
$ps2-blue = rgb(46,102,255)    # #2E66FF (accent)
$ps2-blue-soft = rgb(136,168,255)
$ps2-fg = rgb(221,227,255)
$ps2-fg-dim = rgb(140,163,255)

# Hyprland color ints (AA RR GG BB)
$ps2-blue-a  = 0xee2e66ff       # active borders glow
$ps2-blue-b  = 0xee88a8ff
$ps2-shadow  = 0x332e66ff       # translucent shadow
$ps2-border  = 0x332e66ff
$ps2-bg-a    = 0xcc0a0f1e
EOF

# -------- Hyprland: theme snippet --------
cat > "$THEME_ROOT/hypr/ps2.theme.conf" <<'EOF'
source = $HOME/.config/omarchy/themes/ps2/hypr/ps2.colors.conf

general {
  # keep your own gaps/resize prefs elsewhere; only theme-y bits here
  border_size = 3
  col.active_border = $ps2-blue-a $ps2-blue-b 45deg
  col.inactive_border = $ps2-border
}

decoration {
  rounding = 12
  drop_shadow = yes
  shadow_range = 35
  shadow_render_power = 3
  col.shadow = $ps2-shadow

  blur {
    enabled = yes
    size = 8
    passes = 3
    xray = true
    new_optimizations = on
  }
}

animations {
  enabled = yes
  bezier = ps2, 0.18, 0.8, 0.2, 1.0
  animation = windows, 1, 6, ps2, popin  # snappy open like PS2 tiles
  animation = border, 1, 8, default
  animation = fade, 1, 6, default
  animation = workspaces, 1, 7, ps2, slide
}

dwindle {
  preserve_split = yes
}

group {
  groupbar {
    font_family = Inter
    render_titles = true
    height = 28
    col.active = $ps2-blue-a
    col.inactive = $ps2-border
  }
}

# Optional: gentle blue tint on inactive windows
layerrule = blur, waybar
layerrule = ignorezero, waybar
EOF

# -------- Hyprpaper (wallpaper) --------
cat > "$THEME_ROOT/hypr/hyprpaper.conf" <<'EOF'
preload = $HOME/.config/omarchy/themes/ps2/wallpapers/ps2-uw-3440x1440.png
wallpaper = ,$HOME/.config/omarchy/themes/ps2/wallpapers/ps2-uw-3440x1440.png
splash = false
ipc = off
EOF

# -------- Wallpaper generator --------
cat > "$THEME_ROOT/wallpapers/gen_ps2_wall.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
W=${1:-3440}
H=${2:-1440}
OUT=${3:-$HOME/.config/omarchy/themes/ps2/wallpapers/ps2-uw-3440x1440.png}

# Base: deep indigo radial gradient
convert -size "${W}x${H}" \
  radial-gradient:"#0A0F1E-#000006" mpr:bg

# Subtle blue plasma swirl, blurred and faint
convert -size "${W}x${H}" plasma:fractal -colorspace sRGB \
  -modulate 100,80,140 -blur 0x4 -swirl 120 -normalize \
  -fill "rgba(46,102,255,0.35)" -colorize 25 mpr:swirl

# Starfield speckles
convert -size "${W}x${H}" xc:black +noise random -evaluate Pow 3 -fill white -colorize 15 -alpha on \
  -evaluate Multiply 0.12 mpr:stars

# Composite: bg + (swirl screen) + (stars screen) + center glow
convert mpr:bg mpr:swirl -compose screen -composite \
  mpr:stars -compose screen -composite \
  \( -size "${W}x${H}" radial-gradient:"rgba(46,102,255,0.45)-rgba(46,102,255,0)" \) \
  -gravity center -compose screen -composite \
  "$OUT"
EOF
chmod +x "$THEME_ROOT/wallpapers/gen_ps2_wall.sh"

# Generate the ultrawide wallpaper now
"$THEME_ROOT/wallpapers/gen_ps2_wall.sh" 3440 1440

# -------- Waybar config --------
mkdir -p "$THEME_ROOT/waybar"
cat > "$THEME_ROOT/waybar/config.jsonc" <<'EOF'
// Minimal, clean PS2 bar
{
  "layer": "top",
  "position": "top",
  "height": 36,
  "modules-left": ["hyprland/workspaces"],
  "modules-center": ["clock"],
  "modules-right": ["pulseaudio", "network", "cpu", "memory", "battery", "tray"],
  "hyprland/workspaces": {
    "format": "{icon}",
    "format-icons": {
      "urgent": "●",
      "active": "●",
      "default": "○"
    }
  },
  "clock": { "format": "  %a %d %b  %H:%M", "tooltip-format": "%Y-%m-%d %H:%M:%S" },
  "pulseaudio": { "format": "  {volume}%", "tooltip": true },
  "network": { "format-wifi": "  {essid}", "format-ethernet": "󰈁  wired", "format-disconnected": "󰖪  offline" },
  "cpu": { "interval": 5, "format": "CPU {usage}%" },
  "memory": { "interval": 5, "format": "RAM {percentage}%" },
  "battery": { "format": "{capacity}% {icon}", "format-icons": ["","","","",""] },
  "tray": { "icon-size": 16, "spacing": 8 }
}
EOF

cat > "$THEME_ROOT/waybar/style.css" <<'EOF'
/* PS2 Waybar */
@define-color ps2-bg rgba(10,15,30,0.70);
@define-color ps2-blue #2E66FF;
@define-color ps2-blue-soft #88A8FF;
@define-color ps2-fg #DDE3FF;
@define-color ps2-fg-dim #8CA3FF;

window#waybar {
  background: transparent;
}

#waybar {
  background: @ps2-bg;
  border: 1px solid rgba(46,102,255,0.25);
  border-radius: 12px;
  margin: 6px 10px;
  box-shadow: 0 0 20px rgba(46,102,255,0.18);
  color: @ps2-fg;
  font-family: Inter, sans-serif;
  font-size: 12.5pt;
}

#workspaces button {
  padding: 0 10px;
  margin: 5px 3px;
  border-radius: 10px;
  color: @ps2-fg-dim;
  background: transparent;
  border: 1px solid rgba(46,102,255,0.08);
}

#workspaces button.active {
  color: @ps2-fg;
  border: 1px solid rgba(46,102,255,0.55);
  box-shadow: 0 0 10px rgba(46,102,255,0.35);
  background: rgba(46,102,255,0.10);
}

#workspaces button.urgent {
  border-color: #ef4444;
  box-shadow: 0 0 10px rgba(239,68,68,0.45);
}

#clock, #pulseaudio, #network, #cpu, #memory, #battery, #tray {
  padding: 0 12px;
  margin: 0 4px;
  border-radius: 10px;
  background: rgba(5,9,21,0.30);
  border: 1px solid rgba(46,102,255,0.1);
}

#clock {
  font-weight: 600;
  letter-spacing: 0.5px;
}

tooltip {
  background: rgba(5,9,21,0.92);
  color: @ps2-fg;
  border: 1px solid rgba(46,102,255,0.35);
  border-radius: 10px;
}
EOF

# -------- Rofi (launcher) --------
mkdir -p "$THEME_ROOT/rofi"
cat > "$THEME_ROOT/rofi/ps2.rasi" <<'EOF'
/* PS2 memory-card-like grid with neon blue selection */
* {
  font: "Rajdhani SemiBold 13";
  background: transparent;
  foreground: #DDE3FF;
  text-color: #DDE3FF;
}

window {
  transparency: "real";
  location: center;
  width: 720px;
  border: 1px;
  border-color: rgba(46,102,255,0.35);
  border-radius: 16px;
  padding: 16px;
  background-color: rgba(10,15,30,0.82);
}

mainbox { spacing: 12px; }
inputbar {
  padding: 10px 14px;
  border-radius: 12px;
  background-color: rgba(5,9,21,0.55);
  border: 1px solid rgba(46,102,255,0.25);
}

listview {
  spacing: 10px;
  columns: 4;
  lines: 4;
}

element {
  padding: 10px;
  border-radius: 12px;
  background-color: rgba(5,9,21,0.35);
  border: 1px solid rgba(46,102,255,0.12);
}

element selected {
  background-color: rgba(46,102,255,0.14);
  border: 1px solid rgba(46,102,255,0.55);
  box-shadow: 0 0 12px rgba(46,102,255,0.45);
}

element-text { vertical-align: 0.5; horizontal-align: 0.5; }
EOF

cat > "$THEME_ROOT/rofi/config.rasi" <<'EOF'
configuration {
  modi: "drun,run,window";
  show-icons: true;
  icon-theme: "Papirus-Dark";
  drm: true;
  display-drun: "Apps";
  display-run: "Run";
  display-window: "Windows";
}
@theme "~/.config/omarchy/themes/ps2/rofi/ps2.rasi"
EOF

# -------- swaync (notifications) --------
mkdir -p "$THEME_ROOT/swaync"
cat > "$THEME_ROOT/swaync/config.json" <<'EOF'
{
  "$schema": "https://raw.githubusercontent.com/ErikReider/SwayNotificationCenter/master/schema/config.schema.json",
  "positionX": "right",
  "positionY": "top",
  "layer": "top",
  "control-center-margin-top": 45,
  "control-center-margin-right": 10,
  "widgets": ["inhibitors", "title", "dnd", "notifications"]
}
EOF

cat > "$THEME_ROOT/swaync/style.css" <<'EOF'
@define-color ps2-bg rgba(10,15,30,0.90);
@define-color ps2-blue #2E66FF;
@define-color ps2-fg #DDE3FF;

* {
  font-family: Inter, sans-serif;
  color: @define-color ps2-fg;
}

.control-center {
  background: @ps2-bg;
  border: 1px solid rgba(46,102,255,0.35);
  border-radius: 14px;
  box-shadow: 0 0 25px rgba(46,102,255,0.25);
}

.notification-row .notification {
  background: rgba(5,9,21,0.6);
  border: 1px solid rgba(46,102,255,0.18);
  border-radius: 12px;
}
EOF

# -------- wlogout (power menu) --------
mkdir -p "$THEME_ROOT/wlogout"
cat > "$THEME_ROOT/wlogout/style.css" <<'EOF'
window {
  background-color: rgba(10,15,30,0.9);
}
button {
  color: #DDE3FF;
  background-color: rgba(5,9,21,0.4);
  border: 1px solid rgba(46,102,255,0.25);
  border-radius: 16px;
  padding: 18px 22px;
  margin: 12px;
  box-shadow: 0 0 18px rgba(46,102,255,0.25);
}
button:focus, button:hover {
  background-color: rgba(46,102,255,0.14);
  border-color: rgba(46,102,255,0.55);
  box-shadow: 0 0 16px rgba(46,102,255,0.45);
}
EOF

# -------- Symlinks into your live configs --------
echo "[2/6] Linking theme into your config..."
mkdir -p "$HOME/.config/hypr/conf.d" "$HOME/.config/waybar" "$HOME/.config/rofi" "$HOME/.config/swaync" "$HOME/.config/wlogout"
ln -sf "$THEME_ROOT/hypr/ps2.theme.conf" "$HOME/.config/hypr/conf.d/theme-ps2.conf"
ln -sf "$THEME_ROOT/hypr/hyprpaper.conf"   "$HOME/.config/hypr/hyprpaper.conf"
ln -sf "$THEME_ROOT/waybar/config.jsonc"   "$HOME/.config/waybar/config.jsonc"
ln -sf "$THEME_ROOT/waybar/style.css"      "$HOME/.config/waybar/style.css"
ln -sf "$THEME_ROOT/rofi/config.rasi"      "$HOME/.config/rofi/config.rasi"
ln -sf "$THEME_ROOT/swaync/config.json"    "$HOME/.config/swaync/config.json"
ln -sf "$THEME_ROOT/swaync/style.css"      "$HOME/.config/swaync/style.css"
ln -sf "$THEME_ROOT/wlogout/style.css"     "$HOME/.config/wlogout/style.css"

# -------- Font cache refresh --------
echo "[3/6] Refreshing font cache..."
fc-cache -f >/dev/null || true

# -------- Final hints --------
echo
echo "✅ PS2 theme installed at: $THEME_ROOT"
echo "   Hyprland theme snippet: ~/.config/hypr/conf.d/theme-ps2.conf"
echo "   Waybar config/css:      ~/.config/waybar/"
echo "   Rofi theme:             ~/.config/rofi/config.rasi"
echo "   swaync:                 ~/.config/swaync/"
echo "   wlogout:                ~/.config/wlogout/"
echo
echo "🔵 Wallpaper generated: $HOME/.config/omarchy/themes/ps2/wallpapers/ps2-uw-3440x1440.png"
echo
echo "Next steps:"
echo "  - Ensure hyprpaper is autostarted in Hyprland (exec-once), or run: hyprpaper &"
echo "  - Reload Hyprland: hyprctl reload"
echo "  - Reload Waybar:   killall -SIGUSR2 waybar || waybar &"
echo "  - Reload swaync:   swaync-client -rs || swaync &"
echo
echo "Revert: remove the symlinks above and reload, or switch to another theme."