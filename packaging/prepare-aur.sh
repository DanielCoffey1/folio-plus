#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
file="dist/folio-plus-$(cat VERSION)-x86_64.tar.gz"
hash=$(sha256sum "$file" | cut -d' ' -f1)
cp "$file" packaging/aur/
cd packaging/aur
sed -i "s/^sha256sums=.*/sha256sums=('$hash')/" PKGBUILD
makepkg --printsrcinfo > .SRCINFO
makepkg -f --clean
