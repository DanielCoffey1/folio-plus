#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
version=$(cat VERSION)
name="folio-plus-$version-$(uname -m)"
mkdir -p dist
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
mkdir -p "$out/$name/build"
install -m755 build/folio-plus "$out/$name/build/"
strip "$out/$name/build/folio-plus"
cp LICENSE README.md CHANGELOG.md VERSION setup.py "$out/$name/"
tar -C "$out" -czf "dist/$name.tar.gz" "$name"
cd dist
sha256sum "$name.tar.gz" > "$name.tar.gz.sha256"
