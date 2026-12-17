#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
src=$(mktemp -d)
trap 'rm -rf "$src"' EXIT
git clone -q --depth 1 --branch v0.8.7 https://github.com/omacom/folio.git "$src"
[[ $(git -C "$src" rev-parse HEAD) == ade02c9c91021435c20a1cafc5770debaf6e97b7 ]] || exit 1
git -C "$src" apply "$PWD/folio-plus.patch"
cmake -S "$src" -B "$src/build" -DBUILD_TESTING=OFF -DCMAKE_BUILD_TYPE=Release
cmake --build "$src/build" -j "${JOBS:-4}"
install -Dm755 "$src/build/folio" build/folio-plus
