# Contributing to Omarchy PS2 Theme

Thank you for your interest in contributing to the PS2 theme! We welcome contributions from the community to help improve and expand this theme.

## Ways to Contribute

### 🐛 Bug Reports
- Check if the issue already exists in the GitHub Issues
- Provide detailed reproduction steps
- Include system information (Arch version, Hyprland version, etc.)
- Attach screenshots if applicable

### ✨ Feature Requests
- Search existing issues to avoid duplicates
- Clearly describe the proposed feature
- Explain the use case and benefits
- Consider providing mockups or examples

### 🔧 Code Contributions
- Fork the repository
- Create a feature branch: `git checkout -b feature/your-feature-name`
- Make your changes following the style guidelines below
- Test your changes thoroughly
- Submit a pull request with a clear description

## Development Guidelines

### Theme Structure
```
~/.config/omarchy/themes/ps2/
├── hypr/           # Hyprland configuration
├── waybar/         # Status bar theming
├── rofi/           # Application launcher
├── swaync/         # Notifications
├── wlogout/        # Power menu
└── wallpapers/     # Generated backgrounds
```

### Color Palette Consistency
Stick to the PS2 color scheme defined in `ps2.colors.conf`:
- Background: Deep indigo (`#0A0F1E`, `#050915`)
- Accent: Electric blue (`#2E66FF`)
- Text: Light blue-white (`#DDE3FF`)
- Dimmed: Softer blue (`#8CA3FF`)

### Code Style
- Use 2-space indentation for CSS/RASI files
- Use 4-space indentation for shell scripts
- Keep configuration files well-commented
- Follow existing naming conventions
- Ensure cross-resolution compatibility

### Testing
Before submitting:
1. Test on a clean Omarchy installation
2. Verify all components load correctly
3. Check wallpaper generation works
4. Test theme switching/reverting
5. Ensure no broken symlinks

## Submission Process

### Pull Request Guidelines
1. **Title**: Use descriptive titles (e.g., "Add notification sound configuration")
2. **Description**: 
   - Clearly explain what changes were made
   - Reference any related issues
   - Include screenshots for visual changes
3. **Testing**: Describe how you tested the changes
4. **Breaking Changes**: Call out any breaking changes

### Review Process
- All PRs require review before merging
- Automated checks may be run
- Feedback will be provided constructively
- Be patient as reviews take time

## Community Guidelines

### Be Respectful
- Use welcoming and inclusive language
- Respect different viewpoints and experiences
- Focus on what's best for the community
- Show empathy towards other members

### Stay On Topic
- Keep discussions relevant to the PS2 theme
- Use appropriate channels for different topics
- Search before posting to avoid duplicates

## Development Setup

### Local Testing
```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/omarchy-ps2-theme.git
cd omarchy-ps2-theme

# Make changes to scripts/install-ps2-theme.sh
# Test installation
./scripts/install-ps2-theme.sh

# Test uninstallation
# (Remove symlinks and test reverting)
```

### Component Testing
```bash
# Test individual components
hyprctl reload                    # Hyprland changes
killall -SIGUSR2 waybar          # Waybar changes  
swaync-client -rs                 # Notification changes
```

## Ideas for Contributions

### Enhancements
- Support for additional resolutions
- Alternative color variants (e.g., PS2 green, red themes)
- Additional wallpaper styles
- Integration with more applications
- Performance optimizations

### Quality of Life
- Improved installation script with better error handling
- Automated backup/restore functionality  
- Configuration validation tools
- Better documentation and tutorials

### Community
- Share screenshots and setups
- Write tutorials and guides
- Report compatibility issues
- Test on different hardware/configurations

## Getting Help

If you need help contributing:
- Check the main README for setup instructions
- Browse existing issues for similar questions
- Ask questions in GitHub Discussions
- Join the Omarchy community channels

## Recognition

Contributors will be:
- Listed in the project's contributors section
- Credited in release notes for significant contributions
- Acknowledged in the README for major features

Thank you for helping make the PS2 theme better for everyone! 🎮💙