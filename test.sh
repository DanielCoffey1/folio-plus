#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
sandbox=$(mktemp -d)
trap 'rm -rf "$sandbox"' EXIT
export HOME="$sandbox"
unset HYPRLAND_INSTANCE_SIGNATURE
mkdir -p ~/.config/{hypr,folio} ~/.local/share/applications
echo '-- original' > ~/.config/hypr/bindings.lua
echo 'previous' > ~/.local/share/applications/folio.desktop
printf '[General]\nzoom=1\nother=true\n' > ~/.config/folio/folio.conf
echo '[]' > ~/.config/folio/bookmarks.json
python3 setup.py install
python3 setup.py install
test "$(grep -c folio-plus ~/.config/hypr/bindings.lua)" = 1
test -x ~/.local/bin/folio-plus
grep -q 'viewMode=grid' ~/.config/folio/folio.conf
grep -q 'folio-plus' ~/.local/share/applications/folio.desktop
python3 ~/.local/state/folio-plus/setup.py uninstall
test "$(cat ~/.config/hypr/bindings.lua)" = '-- original'
test "$(cat ~/.local/share/applications/folio.desktop)" = previous
test "$(cat ~/.config/folio/bookmarks.json)" = '[]'
grep -qx 'zoom=1' ~/.config/folio/folio.conf
grep -qx 'other=true' ~/.config/folio/folio.conf
test ! -e ~/.local/bin/folio-plus
rm ~/.config/folio/folio.conf ~/.local/share/applications/folio.desktop
python3 setup.py install
python3 ~/.local/state/folio-plus/setup.py uninstall
test ! -e ~/.config/folio/folio.conf
test ! -e ~/.local/share/applications/folio.desktop
# A late compositor validation failure must revert every change.
mkdir -p "$sandbox/mock"
cat > "$sandbox/mock/hyprctl" <<'MOCK'
#!/usr/bin/env bash
if [[ $1 == configerrors && -e "$HOME/.local/bin/folio-plus" ]]; then
    echo "simulated syntax error"
fi
MOCK
chmod +x "$sandbox/mock/hyprctl"
if PATH="$sandbox/mock:$PATH" HYPRLAND_INSTANCE_SIGNATURE=fake python3 setup.py install 2>"$sandbox/error"; then exit 1; fi
grep -q 'simulated syntax error' "$sandbox/error"
test ! -e ~/.local/bin/folio-plus
test ! -e ~/.config/folio/folio.conf
test ! -e ~/.local/share/applications/folio.desktop
test ! -e ~/.local/state/folio-plus/original.json
test "$(cat ~/.config/hypr/bindings.lua)" = '-- original'
