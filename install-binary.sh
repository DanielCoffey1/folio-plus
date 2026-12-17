#!/usr/bin/env bash
set -euo pipefail
(
[[ $EUID != 0 && $(uname -m) == x86_64 ]]
[[ -f ~/.config/hypr/bindings.lua && $(xdg-mime query default inode/directory) == folio.desktop ]]
pacman -Q libvterm >/dev/null 2>&1 || { echo "Install libvterm with sudo pacman -S libvterm first." >&2; exit 1; }
version=1.6.0-rc1
name="folio-plus-$version-x86_64"
base="https://github.com/DanielCoffey1/folio-plus/releases/download/v$version"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
curl -fsSLO "$base/$name.tar.gz"
curl -fsSLO "$base/$name.tar.gz.sha256"
sha256sum -c "$name.tar.gz.sha256"
tar -xzf "$name.tar.gz"
cd "$name"
python3 setup.py install
)
