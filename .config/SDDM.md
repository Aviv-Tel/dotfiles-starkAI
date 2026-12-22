# SDDM

## Overview

The SDDM (Simple Desktop Display Manager) theme is inspired by **Keyitdev's astronaut-theme**, with artwork and animations inspired by **Calder Moore**.

It's written using **Qt6** and features an animated wallpaper as its main visual element. The appearance can be customized by modifying the theme's configuration file.

Only one theme is used in this setup. There is no need to switch between multiple themes, as all visual customization is handled within the existing theme.

## Features

- **Qt6-Based:** Built using Qt6.
- **Animated Wallpaper:** Features animated visuals as the login screen background.
- **Customizable Appearance:** Colors, fonts, layout, and other visual properties can be adjusted through the configuration.
- **Astronaut-Inspired Design:** Based on Keyitdev's astronaut-theme.
- **Artwork and Animations:** Inspired by Calder Moore.

## Steps to Follow

1. **Install SDDM**

   Make sure SDDM is installed and configured as your system's display manager.

2. **Install the Theme**

   Place the theme directory in the SDDM themes directory:

   `/usr/share/sddm/themes/`

3. **Configure the Theme**

   Open the SDDM configuration file:

   `/etc/sddm.conf` or `/etc/sddm.conf.d/`

   Set your theme under the `[Theme]` section by replcaing the current theme with your new theme:

   ```ini
   [Theme]
   Current=starkai-theme