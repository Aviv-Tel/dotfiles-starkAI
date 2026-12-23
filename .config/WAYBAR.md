# Overview

This setup uses **Waybar** as the status bar for Hyprland, featuring a custom interface based on the **Corrupted Solar System** theme.

The design uses a minimal gold and burgundy-red color scheme, with subtle animations and celestial-inspired workspace indicators.

The configuration is separated into three main parts: Waybar configuration, visual styling, and a custom toggle script.

## Waybar Configuration

The Waybar configuration is located at:

`~/.config/waybar/config.jsonc`

The `config.jsonc` file controls the modules displayed on the status bar and their behavior.

The layout is divided into three sections:

- **Left:** Clock and date.
- **Center:** Workspaces represented by heavenly bodies.
- **Right:** Network, Bluetooth, brightness, volume, battery, and system tray.

The nine workspaces are represented by:

- Mercury
- Venus
- Earth
- Mars
- Jupiter
- Saturn
- Uranus
- Neptune
- Pluto

You can modify the workspace icons, module arrangement, and individual module settings directly in the configuration file.

## Waybar Styling

The visual styling is located at:

`~/.config/waybar/style.css`

The `style.css` file controls the appearance and animations of Waybar.

It includes:

- **Color Scheme:** Gold and burgundy-red accents.
- **Workspace Styling:** Custom celestial workspace indicators and active workspace highlighting.
- **Animations:** Subtle transitions, active workspace effects, and corruption animations.
- **Module Styling:** Custom appearance for the clock, system indicators, and tray.
- **Hover Effects:** Visual feedback when interacting with individual modules.

The styling can be modified to adjust colors, spacing, borders, animations, and other visual properties.

## Waybar Toggle Script

The custom toggle script is located at:

`~/.local/bin/bar-toogle.sh`

This script allows Waybar to be enabled or disabled without manually terminating or launching the process.

Its behavior is straightforward:

- If Waybar is running, the script terminates it.
- If Waybar is not running, the script launches it.

The script requires executable permissions to function.

## Steps to Follow

1. **Install Waybar**

   Install Waybar and the required dependencies:

   ```bash
   sudo pacman -S waybar bluez bluez-utils blueman brightnessctl pavucontrol ttf-jetbrains-mono-nerd
   ```

2. **Configure Waybar**

   Place `config.jsonc` inside:

   `~/.config/waybar/`

   Modify the module arrangement and workspace settings according to your preferences.

3. **Configure Styling**

   Place `style.css` inside:

   `~/.config/waybar/`

   Customize the colors, animations, and appearance if needed.

4. **Configure the Toggle Script**

   Place `bar-toogle.sh` inside:

   `~/.local/bin/`

   Make sure the script has executable permissions:

   ```bash
   chmod +x ~/.local/bin/bar-toogle.sh
   ```

5. **Run Waybar**

   Execute the toggle script to test the configuration:

   ```bash
   ~/.local/bin/bar-toogle.sh
   ```

   By default, I have binded the keybinds to Super + B, in .lua, if you want you are more than free to change it. 

## Configuration Structure

```text
~/.config/
└── waybar/
    ├── config.jsonc              # Waybar module configuration
    ├── style.css                 # Appearance and animations
    └── waybar.md                 # Configuration documentation

~/.local/
└── bin/
    └── bar-toogle.sh             # Custom Waybar toggle script
```