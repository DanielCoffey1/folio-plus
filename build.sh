#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
src=$(mktemp -d)
trap 'rm -rf "$src"' EXIT
git clone -q --depth 1 --branch "${FOLIO_REF:-v0.8.7}" https://github.com/omacom/folio.git "$src"
if [[ -z ${FOLIO_REF:-} ]]; then
    [[ $(git -C "$src" rev-parse HEAD) == ade02c9c91021435c20a1cafc5770debaf6e97b7 ]] || exit 1
fi
git -C "$src" apply --check "$PWD/folio-plus.patch"
git -C "$src" apply "$PWD/folio-plus.patch"
cmake -S "$src" -B "$src/build" -DBUILD_TESTING="${TESTING:-OFF}" -DCMAKE_BUILD_TYPE=Release
cmake --build "$src/build" -j "${JOBS:-4}"
if [[ ${TESTING:-OFF} == ON ]]; then
    mkdir -p "$src/test-home"
    HOME="$src/test-home" XDG_DATA_HOME="$src/test-home/.local/share" XDG_CONFIG_HOME="$src/test-home/.config" XDG_CACHE_HOME="$src/test-home/.cache" ctest --test-dir "$src/build" --output-on-failure -j2
    ./regression.sh "$src/build"
fi
install -Dm755 "$src/build/folio" build/folio-plus
