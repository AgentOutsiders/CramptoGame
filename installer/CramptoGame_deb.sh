#!/usr/bin/env bash
# Installer of CramptoGame for Linux, built as a .deb package (Debian, Ubuntu, Mint...)
# 1. Export the game from Godot (Linux preset): it writes build/linux/CramptoGame.x86_64
# 2. Run this script from anywhere: bash installer/CramptoGame_deb.sh
# The package is written in build/installer/
# Install it with: sudo apt install ./build/installer/cramptogame_1.0.0_amd64.deb
# Remove it with: sudo apt remove cramptogame
# For a new version: change APP_VERSION here, in CramptoGame.iss and in the Godot export presets

set -euo pipefail
# New files and folders get the usual rights: everyone can read them, only the owner can change them
umask 022

APP_NAME="CramptoGame"
# Name of the package for apt: only lower case letters
PACKAGE_NAME="cramptogame"
APP_VERSION="1.0.0"
APP_PUBLISHER="Groupe CramptoGame - BUT Informatique"
APP_EXE="CramptoGame.x86_64"

# Folders of the project, found from the place of this script
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
EXPORT_FILE="$ROOT_DIR/build/linux/$APP_EXE"
ICON_FILE="$ROOT_DIR/game/assets/icon.png"
OUTPUT_DIR="$ROOT_DIR/build/installer"
OUTPUT_FILE="$OUTPUT_DIR/${PACKAGE_NAME}_${APP_VERSION}_amd64.deb"

if [ ! -f "$EXPORT_FILE" ]; then
	echo "The game is not exported: $EXPORT_FILE is missing"
	echo "Export it first from Godot with the Linux preset"
	exit 1
fi

# The package is built in a temporary folder that has the same tree as the system
PACKAGE_DIR="$(mktemp -d)"
# mktemp makes a private folder, but it becomes the root of the system in the package
chmod 755 "$PACKAGE_DIR"
# The temporary folder is removed when the script ends, even after an error
trap 'rm -rf "$PACKAGE_DIR"' EXIT

# The game goes in /opt/cramptogame, the PCK is embedded in the program so it is a single file
install -D -m 755 "$EXPORT_FILE" "$PACKAGE_DIR/opt/$PACKAGE_NAME/$APP_EXE"

# A link in /usr/games lets the player start the game by typing "cramptogame" in a terminal
mkdir -p "$PACKAGE_DIR/usr/games"
ln -s "/opt/$PACKAGE_NAME/$APP_EXE" "$PACKAGE_DIR/usr/games/$PACKAGE_NAME"

# Icon of the game in the menu, the image is 256x256
install -D -m 644 "$ICON_FILE" "$PACKAGE_DIR/usr/share/icons/hicolor/256x256/apps/$PACKAGE_NAME.png"

# Shortcut of the game in the application menu
install -d "$PACKAGE_DIR/usr/share/applications"
cat > "$PACKAGE_DIR/usr/share/applications/$PACKAGE_NAME.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=$APP_NAME
Comment=Jeu sur la vie d'un étudiant en mobilité
Exec=/opt/$PACKAGE_NAME/$APP_EXE
Icon=$PACKAGE_NAME
Terminal=false
Categories=Game;Education;
EOF

# Size of the installed files in KB, apt shows it before the install
INSTALLED_SIZE="$(du -sk --exclude=DEBIAN "$PACKAGE_DIR" | cut -f1)"

# Information of the package read by apt
install -d "$PACKAGE_DIR/DEBIAN"
cat > "$PACKAGE_DIR/DEBIAN/control" <<EOF
Package: $PACKAGE_NAME
Version: $APP_VERSION
Section: games
Priority: optional
Architecture: amd64
Depends: libc6, libgl1
Installed-Size: $INSTALLED_SIZE
Maintainer: $APP_PUBLISHER <cramptogame@example.com>
Description: Jeu sur la vie d'un étudiant en mobilité
 CramptoGame suit un étudiant pendant un semestre à l'université.
 Le joueur gère sa scolarité, son moral et son argent.
EOF

# The files must belong to root once installed, fakeroot does it without sudo
mkdir -p "$OUTPUT_DIR"
fakeroot dpkg-deb --build "$PACKAGE_DIR" "$OUTPUT_FILE"
echo "Package written in $OUTPUT_FILE"
