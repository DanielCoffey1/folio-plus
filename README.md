# Folio+

Folio+ adds tabs, a dashboard and an optional preview panel to [Folio](https://github.com/omacom/folio) on Omarchy. Keep your Files launcher, bookmarks and **Super + Shift + F** shortcut. Folder colors follow your Omarchy theme as it changes.

![Folio+ in Modern mode with a pinned Home tab, Favorites and a dark Omarchy theme](dark.png)

## Install or update

The installer builds **1.5.0-rc1** from source on the main branch. This is a release candidate.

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

## 1.6 · Local preview

- **Storage** now keeps the chart open when you select a folder. Use Back or a breadcrumb to retrace your steps. Open enters a folder in Files and Open in Files opens the displayed location.
- **Duplicates** shows side-by-side image or text previews, paths, timestamps and estimated reclaimable bytes. Click a row to compare. Keep newest and Keep oldest select the other copies for review. Confirm to recheck hashes and send selected copies to Trash. Every group must keep at least one copy.
- **Organize** previews moves by type, modification month or a filename pattern and destination folder. Hidden files, partial downloads and occupied names are skipped. Downloads automation is opt-in and checks every five minutes in an active idle window. Files must be at least two minutes old. Disable it in Settings → File Operations.
- **Operations** adds pause, resume, retry, queue ordering and an estimated time for measured copies. Pausing takes effect at a transfer checkpoint. Retry restarts unfinished files. Right-click Back or Forward for location history.
- **Workspaces** (Ctrl+Alt+W) saves tabs, layout and view settings under a name. Opening one replaces unpinned tabs and skips unavailable locations. The F9 terminal uses libvterm with a separate shell per folder, up to eight per window. Hide keeps sessions running. End shell terminates a session. F4 still opens the external terminal.
- **Compare** accepts two files or folders. It checks contents, sizes and modification dates and shows line differences for small UTF-8 files. **Advanced properties** adds recursive totals, file counts, SHA-256 and confirmed octal permission changes to the selected item.
- **Tags** supports custom names and theme colors. Folio+ updates tagged paths during its own moves, renames and undo. **Clipboard** keeps up to 20 file selections per window and offers open folders as destinations. **Notifications** keeps up to 50 recent messages. Desktop notifications are optional.
- **Custom actions** uses executable names and arguments. Put {} where the selected paths belong. Review each command before running it. Right-click an image to set the Omarchy wallpaper after confirmation.
- **Settings** has a navigation sidebar, with a compact selector in narrow windows. Drag handles in Sidebar to reorder sections or uncheck sections to hide them. Adjust folder view retention in Navigation. Under Integration, check installed apps and dependencies or generate a binding for a folder or workspace. Desktop shortcuts only take effect after adding the generated line to your Hyprland bindings.
- **More tools** in the sidebar and the command palette expose the new features. Search and archive results expand in groups of 500. The interface follows Omarchy colors, font and rounding.

## New in 1.5 · Power user update

- **Commands** opens with Ctrl+Shift+P. Type the name of a tool and press Enter. F11 hides or restores the toolbar, sidebar and status bar.
- **Search** opens with Ctrl+Alt+F. Filter by name, type, extension, minimum size in MiB and modification age. Save up to 30 filters including their folder. The smart folders scan Home for screenshot names, files of at least 100 MiB and files changed in the past seven days. Downloads uses ~/Downloads.
- **Tags** assigns Work, Personal, Important and To Do to selected paths. Find tagged files in the sidebar. Tags stay on this computer and track paths. Retag files after external moves or renames.
- **Split** opens with Ctrl+Alt+N. Drag the divider to resize the panes or double-click to reset it. Select files, then run Copy to other pane or Move to other pane from Commands. Conflicts show timestamps, sizes and previews for common image formats. Enter a new filename to keep both copies under names you choose.
- **Storage** shows directory totals or the largest 500 files. Totals count regular files including hidden files, skip nested mounts and count hard links once. Click the sidebar space indicator to start. **Click a folder to explore its storage or use Open to enter it directly.** Click a file to reveal it in its containing folder.
- **Duplicates** groups nonempty files by size and SHA-256. Show reveals a file. Click a row to review a single copy. Folio+ rechecks the selected file and another matching copy before requesting Trash. Search and duplicate scans skip hidden entries and symlinks. Use Load 500 more for additional matches.
- **Archive** browses ZIP and TAR folders, including compressed TAR formats supported by Python. Select one regular file to extract it beside the archive. Existing names are protected. Use Load 500 more for additional entries.
- **Trash** shows deletion dates, original locations and sizes for the current Trash or the home Trash. Select a row to restore it.
- **Quick Look** opens with Space. Step through files with the arrow keys. DOCX and ODT previews show opening text. The Alt+P inspector can show media dimensions, audio details, duration and PDF page counts when ffprobe and pdfinfo are installed.
- **Settings** groups preferences by task. Choose toolbar buttons and their order, edit command shortcuts or reset them. Navigation can remember view and zoom for up to 200 folder paths. Clear folder history removes those preferences too.
- Persistent thumbnail caches and asynchronous directory loading remain enabled. Presorted folders avoid a second vector of entries. Git refreshes after file work and on focus with a slower fallback timer. Retry or return Home from an unavailable folder.

| Command palette | Advanced search |
| --- | --- |
| ![Commands and their shortcuts](commands.png) | ![Search results filtered by filename](search.png) |

![Storage breakdown for a design folder with four subfolders](storage.png)

## Everyday file management

- Pin a tab from its context menu or press Ctrl+Alt+P. Click its diamond to return to the pinned folder.
- Select multiple items and press F2 to preview a batch rename with prefixes, suffixes and numbering. Ctrl+Z undoes the batch.
- Press Ctrl+L for recent folders and live path suggestions. Use F4 or the terminal button to open a shell here.
- Press Ctrl+J to see transfers across tabs and panes, check speed, cancel a job or remove a queued item.
- Choose Folder Icon from a folder’s context menu. Drag the sidebar or preview edge to resize it. Double-click the edge to reset.
- Press Ctrl+I for ownership, permissions, timestamps and storage details. Folder allocation covers the directory itself.
- See staged (+), modified (M) and untracked (?) Git indicators. Disable them in Settings.
- Open Settings → About Folio+ to see the version, project links and update status. Optional daily checks read the public GitHub VERSION file. Install updates manually.
- Try the compact toolbar, thumbnail fades, themed file badges, grouped menus and shortcuts in empty folders.

![Previewing a Q4 prefix on four Markdown files before renaming them](rename.png)

## Explore Folio+

Use **Settings** to choose Classic, Modern or Monochrome, switch between single-click and double-click opening, or start on Dashboard. Right-click a folder to give it a color from the current palette.

| Light theme | Appearance and behavior |
| --- | --- |
| ![Grid in Catppuccin Latte](light.png) | ![Folio+ General preferences and the About button](settings.png) |
| **Dashboard** | **Preview panel** |
| ![Frequent folders and recent documents](dashboard.png) | ![A Markdown file and its details beside the grid](preview.png) |

<details>
<summary>About Folio+ and update checks</summary>

![About Folio+ with the installed version, project links and update controls](about.png)

Open **Settings → About Folio+** to check for a newer version. Daily checks are off by default. Both manual and automatic checks request the public VERSION file from GitHub. To update, rerun the installer above.

</details>

<details>
<summary>See the Undo notification after creating a folder</summary>

![Undo New Folder notification for Studio archive](undo.png)

</details>

### Preferences

Click the arrow beside a sidebar heading to collapse or expand the section. In Modern and Monochrome, folder tiles show up to three image thumbnails from the first 96 entries. Folio+ skips subfolders. Turn off **Show images on folder tiles** in Settings to disable previews.

Pinned tabs reopen when you start Folio+ without a folder. Unpin a tab before closing it.

**Restore tabs on launch** is off by default. When enabled, closing a window saves its tabs, view modes, zoom levels and active tab locally. The last window closed wins. Launching without a folder restores that session and skips missing folders. Explicit folder launches still open the requested location. Turning restoration off clears the saved session.

### Shortcuts

| Action | Control |
| --- | --- |
| Command palette | Ctrl+Shift+P |
| Advanced search | Ctrl+Alt+F |
| Quick Look | Space, then Left or Right |
| Split panes | Ctrl+Alt+N |
| Focus mode | F11 |
| New tab or open a folder in a tab | Ctrl+T or right-click a folder |
| Reopen a closed tab | Ctrl+Shift+T or the curved arrow beside + (last 20 in this window) |
| Switch tabs | Ctrl+Tab and Ctrl+Shift+Tab |
| Close a split or extra tab | Ctrl+W |
| Pin or unpin the active tab | Ctrl+Alt+P or right-click its title |
| Rename a selection | F2 |
| Recent folders and path suggestions | Ctrl+L |
| Operations across tabs and panes | Ctrl+J |
| Properties | Ctrl+I |
| Open a terminal here | F4 |
| Close an unpinned tab | Middle-click its title while at least two tabs are open |
| Go to your home folder | Click the house beside Up or press Alt+Home |
| Toggle grid/list preview | Alt+P |
| Dashboard | Ctrl+Shift+H |
| Settings | Ctrl+, |
| Set a custom color | Right-click a folder and choose Folder Color |
| Add to Favorites | Ctrl+P or drop onto the pin target |
| Go to an ancestor | Click a breadcrumb |

The dashboard combines Folio Recents with up to ten frequent folders, falling back to favorites and home folders. Visit counts for up to 50 paths stay in the local Folio settings. Turn off remembering and clear the history in Settings. The status bar counts selected file bytes without recursively scanning folders. The inspector needs 510 pixels of pane width. Columns have their own built-in preview.

## Build and test

The 1.6 preview requires libvterm. Run `./regression.sh /path/to/build` for the Folio+ feature tests. With `TESTING=ON`, build.sh runs both CTest and the focused regression suite.

Run `./build.sh` from a clone to produce `build/folio-plus`. Run `TESTING=ON ./build.sh` for the full test suite. Run `./test.sh` on Omarchy to check installation, repeat installation, rollback and removal in a temporary home directory.

Folio+ applies [a patch](folio-plus.patch) to [Folio v0.8.7](https://github.com/omacom/folio/tree/ade02c9c91021435c20a1cafc5770debaf6e97b7). The upstream revision is pinned. System updates do not update this build. Rerun the installer for new Folio+ releases.

### Packaging

Run `TESTING=ON ./build.sh` and `./test.sh` before packaging. Run `./package.sh` to generate a stripped archive and SHA-256 checksum in dist. Extract that archive, change to the extracted directory and run `python3 setup.py install` to install without compiling.

The GitHub Actions workflow checks the pinned revision on pushes and pull requests and tries upstream HEAD weekly. A matching version tag prepares a draft release. Use `./packaging/prepare-aur.sh` with the exact release archive in dist to refresh the package checksum, metadata and local Arch package. After installing the Arch package, run `cd /usr/share/folio-plus && python3 setup.py install` as the desktop user to activate it. Re-run activation after package updates. The binary download script and AUR recipe require a published release before remote installation works.

See the [changelog](CHANGELOG.md) for version notes and limitations.

Independent community project based on Folio by David Heinemeier Hansson. Distributed under the [MIT license](LICENSE).
