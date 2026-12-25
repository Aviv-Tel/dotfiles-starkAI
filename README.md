# Solaris RICE v1.0

A space-themed **Hyprland dotfiles** setup focused on **CLI tools, ASCII art, and minimal desktop styling**.

This is **version 1.0** — usable, but still a work in progress. Some fixes and refinements are still left to be made.

---

## Preview

https://github.com/user-attachments/assets/f6577d83-8c9d-416f-ae27-cf285b3a18b1

---

## What's Included

- **[SDDM](.config/SDDM.md)** — Custom login theme
- **[Rofi](.config/ROFI.md)** — Launcher, power menu, clipboard menu, and wallpaper picker
- **[Kitty](.config/KITTY.md)** — Terminal setup
- **[Fastfetch](.config/KITTY.md)** — Custom ASCII animation
- **[Waybar](.config/WAYBAR.md)** — Solar-system-inspired layout
- **[EWW](.config/EWW.md)** — Widgets and system monitors
- **[AWWW](.config/AWWW.md)** — Wallpaper handling
- **[Hyprlock](.config/HYPRLAND.md)** — Lock screen styling
- **[Mako](.config/HYPRLAND.md)** — Notifications

---

## Theme

This setup is built around:

- **CLI-first usage**
- **ASCII over GUI**
- **Space / solar-system aesthetics**
- **Consistent theming across the desktop**
- **Fast, simple, practical workflow**

## Documentation

Documentation for individual components:

- **[SDDM](.config/SDDM.md)**
- **[Rofi](.config/ROFI.md)**
- **[Kitty](.config/KITTY.md)**
- **[Waybar](.config/WAYBAR.md)** 
- **[EWW](.config/EWW.md)** 
- **[AWWW](.config/AWWW.md)**
- **[Hyprland](.config/HYPRLAND.md)**

---

## Main Scripts

### `.local/bin/`

| Script | Description |
|---|---|
| `wall-pick.sh` | Wallpaper picker / shuffle |
| `powermenu.sh` | Power menu |
| `clipmenu.sh` | Clipboard menu |
| `bar-toggle.sh` | Waybar toggle |
| `hud-boot.sh` | Fastfetch / ASCII boot animation |

### `.config/eww/scripts/`

| Script | Description |
|---|---|
| `ascii_anim.sh` | ASCII animation |
| `cpu_cores.sh` | CPU / network information |
| `todo_interactive.sh` | Interactive todo list |
| `cava_histogram.sh` | Audio visualization |
| `hud-toggle.sh` | EWW toggle |
| `gpu.sh` | GPU statistics |

---

## Directory Layout

```text
.dotfiles/
├── .gitignore
├── LICENSE
├── README.md
├── .local/
│   └── bin/
│       ├── wall-pick.sh
│       ├── powermenu.sh
│       ├── clipmenu.sh
│       ├── bar-toggle.sh
│       └── hud-boot.sh
└── .config/
    ├── hypr/
    │   ├── pic.jpeg
    │   ├── hyprland.lua
    │   └── hyprlock.conf
    ├── EWW.md
    ├── waybar/
    │   ├── style.css
    │   └── config.jsonc
    ├── WAYBAR.md
    ├── eww/
    │   ├── eww.scss
    │   ├── contrib_2026-12.log
    │   ├── scripts/
    │   │   ├── ascii_anim.sh
    │   │   ├── cpu_cores.sh
    │   │   ├── todo_interactive.sh
    │   │   ├── cava_histogram.sh
    │   │   ├── hud-toggle.sh
    │   │   └── gpu.sh
    │   ├── todo.txt
    │   └── eww.yuck
    ├── HYPRLAND.md
    ├── sddm/
    │   └── starkai-theme/
    │       ├── Assets/
    │       ├── Fonts/
    │       ├── Backgrounds/
    │       ├── Components/
    │       ├── Main.qml
    │       ├── Themes/
    │       └── metadata.desktop
    ├── rofi/
    │   ├── hud.rasi
    │   ├── wallpaper.rasi
    │   └── config.rasi
    ├── SDDM.md
    ├── KITTY.md
    ├── fastfetch/
    │   ├── frames/
    │   └── config.jsonc
    ├── mako/
    │   └── config
    ├── ROFI.md
    ├── AWWW.md
    └── kitty/
        └── kitty.conf
```

---

## Installation

### 1. Clone the repository

```bash
git clone <your-repo-url> ~/.dotfiles
cd ~/.dotfiles
```

### 2. Back up existing configurations

```bash
mkdir -p ~/dotfiles-backup

cp -r ~/.config/hypr ~/dotfiles-backup/ 2>/dev/null
cp -r ~/.config/waybar ~/dotfiles-backup/ 2>/dev/null
cp -r ~/.config/eww ~/dotfiles-backup/ 2>/dev/null
cp -r ~/.config/rofi ~/dotfiles-backup/ 2>/dev/null
cp -r ~/.config/kitty ~/dotfiles-backup/ 2>/dev/null
cp -r ~/.config/mako ~/dotfiles-backup/ 2>/dev/null
cp -r ~/.config/sddm ~/dotfiles-backup/ 2>/dev/null
```

### 3. Copy the dotfiles

```bash
cp -r .config/* ~/.config/
cp -r .local/* ~/.local/
```

### 4. Make scripts executable

```bash
chmod +x ~/.local/bin/*
chmod +x ~/.config/eww/scripts/*
```

### 5. Install dependencies

```bash
sudo pacman -S hyprland sddm waybar rofi kitty fastfetch eww mako yazi cava bluez bluez-utils blueman brightnessctl pavucontrol
```

### 6. Enable required services

```bash
sudo systemctl enable sddm
sudo systemctl enable bluetooth
```

---

## Key Notes

- This project is still being refined.
- Some parts may change in future updates.
- The current goal is to showcase the overall look, theme, and workflow of the rice.
- Version 1.0 is not perfect as, additional fixes and improvements are planned.

---

**Solaris RICE v1.0**
