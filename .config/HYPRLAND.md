Here's the updated version with Firefox and Mako added, keeping the same formal documentation style.

markdown


# Overview

This setup uses **Hyprland** as the primary window manager, serving as the foundation that brings together the different components of the desktop environment.

The configuration uses Lua for managing desktop behavior, custom keyboard shortcuts, visual effects, and integration between the different components of the rice.

## Hyprland Configuration

The main Hyprland configuration is located at:

`~/.config/hypr/hyprland.lua`

The `hyprland.lua` file controls the general behavior and appearance of the desktop environment.

It includes:

- **Window Management:** Controls window behavior, layouts, and workspace management.
- **Visual Effects:** Configures blur, shadows, borders, and transparency.
- **Keyboard Shortcuts:** Defines custom keybindings for frequently used actions.
- **Startup Applications:** Launches the required desktop components.
- **Monitor Configuration:** Controls display resolution, refresh rate, and positioning.

## Hyprlock

Hyprlock is used as the custom screen locker.

Its configuration is located at:

`~/.config/hypr/hyprlock.conf`

The configuration controls the lock screen appearance, including:

- **Background:** Custom wallpaper and background appearance.
- **Clock:** Displays the current time and date.
- **Input Field:** Custom password input styling.
- **Animations:** Visual transitions and effects.
- **Additional Elements:** Custom text and decorative elements.

## Firefox

**Firefox** is used as the primary web browser.

Its configuration and customization options allow the browser's appearance and behavior to be adjusted to complement the overall desktop aesthetic.

Firefox can be customized through:

- **Themes:** Custom browser colors and appearance.
- **Extensions:** Additional functionality and customization.
- **Toolbar:** Adjustments to browser layout and interface.
- **User Interface:** Customization of browser elements and browsing experience.

## Mako Notifications

**Mako** is used as the notification daemon for the desktop environment.

Its configuration is located at:

`~/.config/mako/config`

The configuration controls how desktop notifications appear and behave.

It includes:

- **Appearance:** Notification colors, borders, and transparency.
- **Positioning:** Controls where notifications appear on the screen.
- **Timeout:** Defines how long notifications remain visible.
- **Formatting:** Controls notification text and layout.
- **Urgency:** Allows different styling for low, normal, and critical notifications.

Mako provides a consistent notification appearance that complements the overall desktop theme.

## Custom Keyboard Shortcuts

Custom keyboard shortcuts are managed through:

`~/.config/hypr/hyprland.lua`

These shortcuts provide quick access to frequently used applications, window management functions, and desktop utilities.

They include:

- Application launching.
- Terminal access.
- Window movement and resizing.
- Workspace switching.
- Screenshot utilities.
- Waybar toggling.
- EWW widget controls.
- Screen locking.
- Session management.

## Lua Customization

Lua is used to manage the overall Hyprland configuration and additional desktop customization.

It provides a structured way to organize configuration settings, keybindings, animations, and desktop behavior.

The Lua configuration helps maintain consistency between the different components without having to manage every setting independently.

## Steps to Follow

1. **Configure Hyprland**

   Place `hyprland.lua` inside:

   `~/.config/hypr/`

   Customize window behavior, visual effects, monitor settings, and keyboard shortcuts.

2. **Configure Hyprlock**

   Place `hyprlock.conf` inside:

   `~/.config/hypr/`

   Customize the lock screen background, clock, input field, and other visual elements.

3. **Configure Firefox**

   Install Firefox and customize its appearance through themes, extensions, and browser settings.

4. **Configure Mako**

   Place the Mako configuration file inside:

   `~/.config/mako/config`

   Customize notification appearance, positioning, timeout, and urgency settings.

5. **Configure Keyboard Shortcuts**

   Modify the keybindings in `hyprland.lua` to launch applications and control the different desktop components.

6. **Configure Lua Customization**

   Add or modify the Lua configuration and supporting scripts according to your setup.

7. **Integrate Desktop Components**

   Configure the startup commands and application interactions to ensure Waybar, EWW, Mako, and other desktop components work together.

## Configuration Structure

```text
~/.config/
├── hypr/
│   ├── hyprland.lua        # Main Hyprland configuration
│   └── hyprlock.conf       # Lock screen configuration
│
├── mako/
│   └── config              # Notification configuration
│
└── firefox/                # Browser profile and customization
```