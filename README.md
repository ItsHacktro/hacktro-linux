# Hacktro Linux (Not Tested yet so be aware)

My personal Fedora Linux setup and configuration backup.

A collection of my dotfiles, wallpapers, package lists, repository information, and an automated restoration script.

## What's included

### Desktop environment
- Hyprland configuration
- Hyprland keybindings
- Animations, window rules and workspace settings
- Monitor and input configuration
- Startup scripts

### Applications
- Noctalia configuration
- Fish shell configuration
- Kitty terminal configuration
- Zed editor settings, keybindings and snippets

### Personalization
- Wallpapers
- Themes and color palettes
- Fonts and other saved settings

### System backup
- Installed RPM package list
- Flatpak application list
- Enabled DNF repository information
- DNF repository configuration files

## Installation

This repository is intended to restore my setup on a fresh Fedora installation.

### 1. Install Git

```bash
sudo dnf install git -y
```

### 2. Clone the repository

```bash
git clone https://github.com/ItsHacktro/hacktro-linux.git
cd hacktro-linux
```

### 3. Run the installer

```bash
chmod +x install.sh
./install.sh
```

The installer will request sudo access when needed.

## What install.sh does

1. Checks that the system is Fedora.
2. Installs DNF plugins.
3. Enables the required COPR repositories.
4. Installs RPM Fusion.
5. Installs saved RPM packages.
6. Installs saved Flatpak applications.
7. Backs up existing desktop configurations.
8. Restores saved dotfiles.
9. Restores wallpapers.

## Important notes

- Existing configurations are backed up before restoration.
- The installer does not overwrite machine-specific files such as `/etc/fstab`.
- Some packages may be unavailable or require additional repositories.
- A restart may be needed after restoration.
- This is a personal configuration backup, not a complete Fedora system image.

## Repository structure

```text
hacktro-linux/
├── dotfiles/
│   ├── fish/
│   ├── hypr/
│   ├── kitty/
│   ├── noctalia/
│   └── zed/
├── packages/
│   ├── rpm.txt
│   └── flatpak.txt
├── system/
│   ├── environment
│   ├── fstab
│   ├── greetd/
│   └── repos/
├── wallpapers/
├── scripts/
├── install.sh
└── README.md
```

## Credits

- [minimaLinux](https://github.com/Echilonvibin/minimaLinux) — Original Fedora setup inspiration.

---

Made for my own Fedora setup.
