# Preview Images

This directory contains preview images and screenshots of the PS2 theme in action.

## Required Screenshots

To complete the theme showcase, please add the following screenshots:

- `desktop-preview.png` - Full desktop with PS2 theme applied
- `rofi-preview.png` - Application launcher with 4x4 grid layout
- `waybar-preview.png` - Status bar with PS2 styling
- `swaync-preview.png` - Notification center

## Screenshot Guidelines

- Use 1920x1080 or higher resolution
- Capture in PNG format for best quality
- Show the theme's key visual elements:
  - Deep indigo/blue color scheme
  - Neon blue accents and glows
  - Translucent elements with blur effects
  - Memory card-inspired UI layouts

## Taking Screenshots

```bash
# Full desktop
grim ~/desktop-screenshot.png

# Specific window
grim -g "$(slurp)" ~/window-screenshot.png

# Save to preview directory
cp ~/screenshot.png ~/.config/omarchy/themes/ps2/preview/
```

Once screenshots are added, they will be automatically displayed in the main README.