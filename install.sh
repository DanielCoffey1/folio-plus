#!/usr/bin/env bash
set -euo pipefail
(
[[ $EUID != 0 ]] || { echo "Run as your desktop user." >&2; exit 1; }
[[ -f ~/.config/hypr/bindings.lua && -f /usr/share/applications/folio.desktop ]] || { echo "Requires Omarchy with Lua bindings and stock Folio."; exit 1; }
[[ $(xdg-mime query default inode/directory) == folio.desktop ]] || { echo "Set Folio as the default file manager first."; exit 1; }
missing=()
for pkg in git base-devel cmake python libvterm qt6-base qt6-declarative qt6-wayland glib2 fontconfig zlib; do
    pacman -Q "$pkg" >/dev/null 2>&1 || missing+=("$pkg")
done
if (( ${#missing[@]} )); then
    sudo pacman -S --needed "${missing[@]}" </dev/tty
fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
git clone -q --depth 1 https://github.com/DanielCoffey1/folio-plus.git "$work"
cd "$work"
./build.sh
python3 setup.py install
hyprctl reload
hyprctl configerrors
echo 'Open a new Files window with Super + Shift + F.'
)
