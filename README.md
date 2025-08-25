# Omarchy PS2 Theme

A PlayStation 2-inspired theme for Omarchy (Hyprland) featuring deep blues, neon accents, and memory card-like UI elements. This theme provides a complete visual overhaul including window decorations, status bar, application launcher, notifications, and wallpapers.

## Preview

![PS2 Theme Screenshot](preview/desktop-preview.png)
*Deep indigo backgrounds with neon blue accents inspired by PS2's iconic aesthetic*

## Features

- 🎮 **PS2-inspired color palette** - Deep indigo backgrounds with electric blue accents
- 🖼️ **Dynamic wallpaper generation** - Procedurally generated ultrawide wallpapers with plasma effects
- 🎨 **Complete UI theming** - Hyprland, Waybar, Rofi, SwayNC, and wlogout
- ✨ **Smooth animations** - PS2-style snappy window transitions
- 🔧 **Safe installation** - Only touches `~/.config`, fully reversible
- 📱 **Memory card aesthetics** - Grid-based launcher reminiscent of PS2 save manager

## What's Themed

- **Hyprland** - Window borders, shadows, animations with blue glow effects
- **Waybar** - Clean status bar with translucent PS2-styled modules
- **Rofi** - Memory card-like 4x4 grid application launcher
- **SwayNC** - Notification center with PS2 color scheme
- **wlogout** - Power menu with consistent theming
- **Wallpaper** - Generated ultrawide backgrounds with starfield and plasma swirls

## Requirements

- Arch Linux (or Arch-based distribution)
- Omarchy/Hyprland setup
- sudo access for package installation

### Dependencies (auto-installed)
- waybar
- rofi-wayland  
- hyprpaper
- swaync
- wlogout
- imagemagick (for wallpaper generation)
- Fonts: Inter, Rajdhani, Noto
- Papirus icon theme

## Installation

### Quick Install

```bash
# Download and run the installation script
curl -sSL https://raw.githubusercontent.com/[YOUR_USERNAME]/omarchy-ps2-theme/main/scripts/install-ps2-theme.sh | bash
```

### Manual Installation

```bash
# Clone the repository
git clone https://github.com/[YOUR_USERNAME]/omarchy-ps2-theme.git
cd omarchy-ps2-theme

# Run the installation script
chmod +x scripts/install-ps2-theme.sh
./scripts/install-ps2-theme.sh
```

### Post-Installation

1. **Reload Hyprland**: `hyprctl reload`
2. **Start/restart components**:
   ```bash
   # Start hyprpaper for wallpaper
   hyprpaper &
   
   # Restart waybar
   killall -SIGUSR2 waybar || waybar &
   
   # Restart notification daemon  
   swaync-client -rs || swaync &
   ```

## Configuration

### Custom Wallpaper Sizes

Generate wallpapers for different resolutions:

```bash
# Navigate to wallpaper generator
cd ~/.config/omarchy/themes/ps2/wallpapers/

# Generate for different sizes
./gen_ps2_wall.sh 1920 1080  # 1080p
./gen_ps2_wall.sh 2560 1440  # 1440p  
./gen_ps2_wall.sh 3440 1440  # Ultrawide
```

### Color Customization

Edit the color palette in:
```
~/.config/omarchy/themes/ps2/hypr/ps2.colors.conf
```

Available color variables:
- `$ps2-bg-0` - Deepest background
- `$ps2-bg-1` - Secondary background  
- `$ps2-blue` - Primary accent color
- `$ps2-blue-soft` - Softer accent variant
- `$ps2-fg` - Primary text color
- `$ps2-fg-dim` - Dimmed text color

## File Structure

```
~/.config/omarchy/themes/ps2/
├── hypr/
│   ├── ps2.colors.conf      # Color palette
│   ├── ps2.theme.conf       # Hyprland theming
│   └── hyprpaper.conf       # Wallpaper configuration
├── waybar/
│   ├── config.jsonc         # Waybar modules
│   └── style.css            # Waybar styling
├── rofi/
│   ├── config.rasi          # Rofi configuration
│   └── ps2.rasi            # PS2 theme
├── swaync/
│   ├── config.json          # Notification settings
│   └── style.css            # Notification styling
├── wlogout/
│   └── style.css            # Power menu styling
└── wallpapers/
    ├── gen_ps2_wall.sh      # Wallpaper generator
    └── *.png               # Generated wallpapers
```

## Uninstall

To revert to your previous theme:

```bash
# Remove theme symlinks
rm ~/.config/hypr/conf.d/theme-ps2.conf
rm ~/.config/hypr/hyprpaper.conf
rm ~/.config/waybar/config.jsonc
rm ~/.config/waybar/style.css
rm ~/.config/rofi/config.rasi
rm ~/.config/swaync/config.json
rm ~/.config/swaync/style.css
rm ~/.config/wlogout/style.css

# Reload components
hyprctl reload
killall -SIGUSR2 waybar
swaync-client -rs
```

The theme files remain in `~/.config/omarchy/themes/ps2/` for future use.

## Contributing

Contributions are welcome! Please feel free to:

- Report bugs or issues
- Suggest new features or improvements  
- Submit pull requests
- Share screenshots of your setup

### Development

To modify the theme:

1. Edit files in `~/.config/omarchy/themes/ps2/`
2. Test changes by reloading components
3. Submit improvements via pull request

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Credits

- Inspired by PlayStation 2's iconic blue aesthetic
- Built for the [Omarchy](https://github.com/omarchy-os/omarchy) Hyprland distribution
- Uses ImageMagick for procedural wallpaper generation

## Screenshots

| Component | Preview |
|-----------|---------|
| Desktop | ![Desktop](preview/desktop-preview.png) |
| Launcher | ![Rofi](preview/rofi-preview.png) |
| Status Bar | ![Waybar](preview/waybar-preview.png) |
| Notifications | ![SwayNC](preview/swaync-preview.png) |

---

**Made with 💙 for the Omarchy community**