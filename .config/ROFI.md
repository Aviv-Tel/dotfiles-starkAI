# Rofi-Wayland

## Overview

This setup uses **Rofi-Wayland** as the application launcher and menu interface. It is the Wayland-compatible version of Rofi, replacing the traditional X11-based Rofi.

The configuration is organized into separate files to keep the main application launcher, overall visual theme, and standalone launcher scripts independent.

## Application Launcher

The application launcher uses two RASI configuration files:

- **`config.rasi`** – Contains the main application launcher configuration, including its layout and general behavior.
- **`hud.rasi`** – Defines the overall visual theme and appearance of the application launcher.

The `config.rasi` file handles the launcher configuration, while `hud.rasi` is responsible for its visual presentation.

## Power Menu Launcher

The Power Menu is a standalone launcher script located in:

`~/.local/bin/powermenu.sh`

Unlike the main application launcher, the Power Menu is managed through its own shell script rather than being configured as part of the main Rofi configuration.

The script handles the Power Menu interface and its available system power options.

## Clipboard Launcher

The Clipboard Launcher is another standalone script located in:

`~/.local/bin/clipmenu.sh`

It provides a separate interface for accessing clipboard history and managing copied content.

Like the Power Menu, it operates independently of the main application launcher configuration.

## Configuration Structure

```text
~/.config/rofi/
├── config.rasi    # Main application launcher configuration
└── hud.rasi       # Overall application launcher theme

~/.local/bin/
├── powermenu.sh   # Standalone Power Menu launcher
└── clipmenu.sh    # Standalone Clipboard Launcher