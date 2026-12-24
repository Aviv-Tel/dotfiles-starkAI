
# Overview

This setup uses **AWWW (An Answer to your Wayland Wallpaper Woes)** as the wallpaper daemon for Hyprland, combined with **Rofi** as the graphical wallpaper picker.

The configuration allows wallpapers to be selected manually or shuffled using a custom script. Both static and animated wallpapers are supported, providing flexibility between regular desktop backgrounds and dynamic wallpapers.

All wallpapers are stored in the AWWW configuration directory, while a custom shell script handles wallpaper selection and switching.

## AWWW Wallpaper Daemon

AWWW is used to manage and display wallpapers across the desktop.

Its wallpaper collection is stored at:

`~/.config/awww/`

The directory contains both static and animated wallpapers.

Supported formats include:

- PNG
- JPG
- JPEG
- GIF

The daemon runs in the background and allows wallpapers to be changed without restarting the wallpaper service.

## Rofi Wallpaper Picker

Rofi is used as the graphical interface for selecting wallpapers.

It provides a convenient way to browse and select wallpapers without manually entering file paths through the terminal.

## Wallpaper Shuffle Script

The custom wallpaper script is located at:

`~/.local/bin/wall-pick.sh`

This script handles wallpaper selection and switching.

Its functionality includes:

- Selecting wallpapers from the configured wallpaper directory.
- Opening Rofi as the graphical wallpaper picker.
- Applying the selected wallpaper through AWWW.
- Shuffling between available wallpapers.
- Supporting both static and animated wallpapers.

The script can be modified to adjust wallpaper selection behavior, transition effects, and other settings.

Make sure the script has executable permissions:

```bash
chmod +x ~/.local/bin/wall-pick.sh
```

## Wallpaper Collection and Credits

The wallpaper collection is stored in:

`~/.config/awww/`

The artwork used in this setup is credited to **Calder Moore**.

Artist Portfolio:

[Calder Moore - ArtStation](https://www.artstation.com/caldermoore)

All artwork credits belong to their respective creator.

## Steps to Follow

1. **Install AWWW**

   Install the wallpaper daemon:

   ```bash
   sudo pacman -S awww
   ```

2. **Install Rofi**

   Install Rofi as the graphical wallpaper picker:

   ```bash
   sudo pacman -S rofi
   ```

3. **Configure Wallpapers**

   Place your wallpaper collection inside:

   `~/.config/awww/`

   Both static and animated wallpapers can be stored in this directory.

4. **Configure the Wallpaper Script**

   Place `wall-pick.sh` inside:

   `~/.local/bin/`

   Make the script executable:

   ```bash
   chmod +x ~/.local/bin/wall-pick.sh
   ```

5. **Start the AWWW Daemon**

   Add the following to your Hyprland startup configuration:

   ```lua
   -- Start AWWW wallpaper daemon
    hl.on("hyprland.start", function()
        hl.exec_cmd("awww-daemon")
    end)
   ```

   This ensures the wallpaper daemon starts automatically when Hyprland launches.

6. **Launch the Wallpaper Picker**

   Execute the script:

   ```bash
   ~/.local/bin/wall-pick.sh
   ```

   Rofi will open, allowing you to select or shuffle between available wallpapers.

## Configuration Structure

```text
~/.config/
└── awww/
│   ├── solar.gif
│   └── solar.jpg
├── rofi
    ├── ...
    └── wallpaper.rasi

~/.local/
└── bin/
    └── wall-pick.sh       # Wallpaper selection and shuffle script
```

## Credits

Wallpaper artwork by **[Calder Moore](https://www.artstation.com/caldermoore)**.

All artwork belongs to its respective creator.