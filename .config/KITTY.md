# Overview

This setup uses **Kitty** as the primary terminal emulator, combined with **Fastfetch** to display PC and desktop information.

A custom ASCII art animation is also included, using individual text frames and a custom shell script to play the animation at boot.

The configuration is separated into three main parts: terminal appearance, system information, and ASCII art animation.

## Kitty Terminal

The Kitty terminal configuration is located at:

`~/.config/kitty/kitty.conf`

The `kitty.conf` file controls the terminal's appearance and general configuration.

It includes:

- **Terminal Colors:** Custom color scheme for the terminal.
- **Font Configuration:** Defines the font family and font size.
- **Appearance:** Controls the overall look and feel of the terminal.

Go to `~/.bashrc`
Add this line at the bottom of the code and change the Color according to your choice: 
`
PS1='\[\033[38;2;212;175;55m\][\u]\[\033[38;2;128;0;32m\] : \  [\033[38;2;201;162;39m\]'
   trap 'printf "\033[0m"' DEBUG
`

## Fastfetch

Fastfetch is used to display PC and desktop environment information directly in the terminal.

Its configuration is located at:

`~/.config/fastfetch/config.jsonc`

The `config.jsonc` file determines which system information is displayed, allowing you to customize the information shown when Fastfetch runs.

This can include:

- Operating system.
- Kernel version.
- Host information.
- Desktop environment.
- Window manager.
- Terminal information.
- Hardware specifications.
- Memory usage.
- Other system details.

## ASCII Art Animation

The ASCII art animation is made up of individual text frames stored in:

`~/.config/fastfetch/frames/`

The directory contains 24 frames:

- `frames1.txt`
- `frames2.txt`
- `frames3.txt`
- ...
- `frames24.txt`

Each text file represents an individual frame of the animation.

You can replace the existing ASCII art with your own designs, provided the frame filenames and formatting remain compatible with the animation script.

## Boot Animation Script

The custom animation script is located at:

`~/.local/bin/hud-boot.sh`

This shell script is responsible for running the ASCII art animation using the individual frames stored in the Fastfetch frames directory.

It handles animation playback when the terminal is launched at boot.

The script can be modified to change the animation behavior, frame timing, or other playback settings.

## Steps to Follow

1. **Install Kitty**

   Make sure Kitty is installed and configured as your preferred terminal emulator.

2. **Configure Kitty**

   Place `kitty.conf` inside:

   `~/.config/kitty/`

   Modify the font and color settings according to your preferences.

3. **Configure Fastfetch**

   Place `config.jsonc` inside:

   `~/.config/fastfetch/`

   Adjust the configuration to choose which desktop and hardware information you want Fastfetch to display.

4. **Customize the ASCII Art**

   Navigate to:

   `~/.config/fastfetch/frames/`

   Replace the existing ASCII art frames with your preferred designs.

   Make sure the frame filenames and structure remain compatible with the animation script.

5. **Configure the Animation Script**

   Place `hud-boot.sh` inside:

   `~/.local/bin/`

   Make sure the script has executable permissions.

   ```bash
   chmod +x ~/.local/bin/hud-boot.sh

6. **Run the Animation**
    Execute the script to test the animation:
    `~/.local/bin/hud-boot.sh`

## Configuration Structure

~/.config/
├── kitty/
│   └── kitty.conf                  # Terminal colors and fonts
│
└── fastfetch/
    ├── config.jsonc                # System information configuration
    │
    └── frames/
        ├── frames1.txt             # ASCII animation frame 1
        ├── frames2.txt             # ASCII animation frame 2
        ├── frames3.txt             # ASCII animation frame 3
        ├── ...
        └── frames24.txt            # ASCII animation frame 24

~/.local/bin/
└── hud-boot.sh                     # Custom ASCII animation script