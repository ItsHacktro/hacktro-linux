#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/hacktro-restore-backup-$(date +%Y%m%d-%H%M%S)"
WALLPAPER_TARGET="$HOME/Pictures/Walpapers"

if [[ $EUID -eq 0 ]]; then
    echo "Run this script as your normal user, NOT with sudo."
    exit 1
fi

if [[ ! -f /etc/fedora-release ]]; then
    echo "This installer requires Fedora."
    exit 1
fi

if command -v dnf5 >/dev/null 2>&1; then
    DNF=dnf5
    PLUGIN=dnf5-plugins
else
    DNF=dnf
    PLUGIN=dnf-plugins-core
fi

echo "================================"
echo "       HACKTRO LINUX RESTORE"
echo "================================"
echo "Backup location: $BACKUP"

mkdir -p "$BACKUP"

# Enable required COPR repositories
echo "Installing DNF plugins..."
sudo "$DNF" install -y "$PLUGIN"

echo "Enabling minimaLinux COPR repositories..."
sudo "$DNF" copr enable -y lionheartp/Hyprland
sudo "$DNF" copr enable -y leloubil/wl-clip-persist
sudo "$DNF" copr enable -y tofik/nwg-shell

# RPM Fusion
echo "Installing RPM Fusion..."
sudo "$DNF" install -y \
    "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" \
    "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"

# Install RPM packages
if [[ -s "$ROOT/packages/rpm.txt" ]]; then
    echo "Installing saved RPM packages..."

    mapfile -t PACKAGES < <(
        grep -Ev '^[[:space:]]*(#|$)' "$ROOT/packages/rpm.txt" |
        sort -u
    )

    if (( ${#PACKAGES[@]} > 0 )); then
        if ! sudo "$DNF" install -y "${PACKAGES[@]}"; then
            echo "Batch installation failed. Trying packages individually..."
            FAILED=()

            for package in "${PACKAGES[@]}"; do
                if ! sudo "$DNF" install -y "$package"; then
                    FAILED+=("$package")
                fi
            done

            if (( ${#FAILED[@]} > 0 )); then
                printf '%s\n' "${FAILED[@]}" > "$ROOT/packages/failed-rpm.txt"
                echo "Some packages could not be installed."
                echo "See packages/failed-rpm.txt"
            fi
        fi
    fi
fi

# Install Flatpak and configure Flathub
echo "Setting up Flatpak..."
sudo "$DNF" install -y flatpak

flatpak remote-add --user --if-not-exists flathub \
    https://flathub.org/repo/flathub.flatpakrepo

if [[ -s "$ROOT/packages/flatpak.txt" ]]; then
    echo "Installing saved Flatpak applications..."

    while IFS= read -r app; do
        [[ -z "$app" || "$app" == "Application" ]] && continue

        flatpak install --user -y flathub "$app" || \
            echo "Could not install Flatpak: $app"
    done < "$ROOT/packages/flatpak.txt"
fi

# Back up existing configurations
echo "Backing up existing configurations..."

for folder in hypr fish kitty noctalia zed; do
    target="$HOME/.config/$folder"

    if [[ -d "$target" ]]; then
        mkdir -p "$BACKUP/.config"
        cp -a "$target" "$BACKUP/.config/"
    fi
done

# Restore configurations without rewriting their contents
echo "Restoring configurations..."

for folder in hypr fish kitty noctalia zed; do
    source="$ROOT/dotfiles/$folder"
    target="$HOME/.config/$folder"

    if [[ -d "$source" ]]; then
        mkdir -p "$target"
        cp -a "$source/." "$target/"
    fi
done

# Back up and restore wallpapers
if [[ -d "$ROOT/wallpapers" ]]; then
    if [[ -d "$WALLPAPER_TARGET" ]]; then
        mkdir -p "$BACKUP/Pictures"
        cp -a "$WALLPAPER_TARGET" "$BACKUP/Pictures/"
    fi

    echo "Restoring wallpapers..."
    mkdir -p "$WALLPAPER_TARGET"
    cp -a "$ROOT/wallpapers/." "$WALLPAPER_TARGET/"
fi

echo
echo "================================"
echo "       RESTORE FINISHED"
echo "================================"
echo "Previous configurations: $BACKUP"
echo "Failed RPM packages, if any: packages/failed-rpm.txt"
echo
echo "Restart your computer to apply changes."
