# Folio+

A Finder-inspired customization of [Folio](https://github.com/omacom/folio) for Omarchy. Keep the Files launcher, icon and **Super + Shift + F** shortcut. Folder colors follow your active Omarchy theme, even while the window is open.

![Folio+ grid with the dark Omarchy palette](dark.png)
![The same folders in Catppuccin Latte](light.png)

## 1.2.0-rc1 local test build

The public installer on main still installs the published version. To try the code from this checkout, run `./build.sh && ./test.sh && python3 setup.py install` as your user. Run `python3 ~/.local/state/folio-plus/setup.py uninstall` to restore previous launchers and shortcuts.

| Action | Control |
| --- | --- |
| New tab or open a folder in a tab | Ctrl+T or right-click a folder |
| Switch tabs | Ctrl+Tab and Ctrl+Shift+Tab |
| Close a split or extra tab | Ctrl+W |
| Toggle grid/list preview | Alt+P |
| Dashboard | Ctrl+Shift+H |
| Settings | Ctrl+, |
| Set a custom color | Right-click a folder and choose Folder Color |
| Add to Favorites | Ctrl+P or drop onto the pin target |
| Go to an ancestor | Click a breadcrumb |

The dashboard combines Folio Recents with up to ten frequent folders, falling back to favorites and home folders. Visit counts for up to 50 paths stay in the local Folio settings. Turn off remembering and clear the history in Settings. The status bar counts selected file bytes without recursively scanning folders. The inspector needs 510 pixels of pane width. Columns have their own built-in preview.

### Packaging

Run `TESTING=ON ./build.sh` and `./test.sh` before packaging. Run `./package.sh` to generate a stripped archive and SHA-256 checksum in dist. Extract that archive, change to the extracted directory and run `python3 setup.py install` to install without compiling.

The workflow checks the pinned revision on pushes and pull requests and tries upstream HEAD weekly. A matching version tag prepares a draft release. Use `./packaging/prepare-aur.sh` with the exact release archive in dist to refresh the package checksum, metadata and local Arch package. After installing the Arch package, run `cd /usr/share/folio-plus && python3 setup.py install` as the desktop user to activate it. Re-run activation after package updates. The binary download script and AUR recipe require a published release before remote installation works.

## What changes

- Distinct folder icons for Downloads, Documents, Pictures, Music, Videos and Projects
- Rounded selection highlights, larger labels and a tinted sidebar with common locations first
- Toolbar buttons for New Folder, Search and Up alongside Back and Forward
- Grid view at 115% zoom with folders first on initial installation

## Install or update

Requires Arch Linux with Omarchy's Lua bindings and stock Folio as the default directory handler. Close Files windows first. Review [install.sh](install.sh), [build.sh](build.sh) and [setup.py](setup.py) before running.

```bash
curl -fsSL https://raw.githubusercontent.com/DanielCoffey1/folio-plus/main/install.sh | bash
```

Run as your desktop user. Pacman may ask for your password to install missing build dependencies. Compilation defaults to four jobs. Open Files with **Super + Shift + F** after installation.

The installer adds a per-user launcher override, appends a shortcut to `~/.config/hypr/bindings.lua` and changes three preferences in `~/.config/folio/folio.conf`. It leaves bookmarks, documents and the system package in place. Terminal launches of `folio` and system file choosers still use stock Folio.

## Uninstall

```bash
python3 ~/.local/state/folio-plus/setup.py uninstall && hyprctl reload
```

This removes the custom binary and shortcut, restores the previous launcher and rolls back the three preferences if unchanged. Backup files and installed build dependencies remain.

## Build and test

Run `./build.sh` from a clone to produce `build/folio-plus`. Run `./test.sh` on Omarchy to test installation, repeated installation and removal in a temporary home directory.

Folio+ applies [a small patch](folio-plus.patch) to [Folio v0.8.7](https://github.com/omacom/folio/tree/ade02c9c91021435c20a1cafc5770debaf6e97b7). The upstream revision is pinned. System updates do not update this build. Rerun the installer for new Folio+ releases.

Independent community project based on Folio by David Heinemeier Hansson. Distributed under the [MIT license](LICENSE).
