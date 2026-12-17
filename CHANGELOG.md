# Release notes

## 1.6.0-rc1 · Refinement update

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

## 1.5.0-rc1 · Power user update

- **Commands** opens with Ctrl+Shift+P. Type the name of a tool and press Enter. F11 hides or restores the toolbar, sidebar and status bar.
- **Search** opens with Ctrl+Alt+F. Filter by name, type, extension, minimum size in MiB and modification age. Save up to 30 filters including their folder. The smart folders scan Home for screenshot names, files of at least 100 MiB and files changed in the past seven days. Downloads uses ~/Downloads.
- **Tags** assigns Work, Personal, Important and To Do to selected paths. Find tagged files in the sidebar. Tags stay on this computer and track paths. Retag files after moving or renaming them.
- **Split** opens with Ctrl+Alt+N. Drag the divider to resize the panes or double-click to reset it. Select files, then run Copy to other pane or Move to other pane from Commands. Conflicts show timestamps, sizes and previews for common image formats. Enter a new filename to keep both copies under names you choose.
- **Storage** shows directory totals or the largest 500 files. Totals count regular files including hidden files, skip nested mounts and count hard links once. Click a folder to open it directly or a file to reveal it in its containing folder.
- **Duplicates** groups nonempty files by size and SHA-256. Show reveals a file. Click a row to review a single copy. Folio+ rechecks the selected file and another matching copy before requesting Trash. Search and duplicate scans skip hidden entries and symlinks. Search returns up to 2,000 matches.
- **Archive** browses ZIP and TAR folders, including compressed TAR formats supported by Python. Select one regular file to extract it beside the archive. Existing names are protected. The browser reads up to 5,000 entries.
- **Trash** shows deletion dates, original locations and sizes for the current Trash or the home Trash. Select a row to restore it.
- **Quick Look** opens with Space. Step through files with the arrow keys. DOCX and ODT previews show opening text. The Alt+P inspector can show media dimensions, audio details, duration and PDF page counts when ffprobe and pdfinfo are installed.
- **Settings** groups preferences by task. Choose toolbar buttons and their order, edit command shortcuts or reset them. Navigation can remember view and zoom for up to 200 folder paths. Clear folder history removes those preferences too.
- Persistent thumbnail caches and asynchronous directory loading remain enabled. Presorted folders avoid a second vector of entries. Git refreshes after file work and on focus with a slower fallback timer. Retry or return Home from an unavailable folder.

## 1.4.0-rc1 · Workflow update

- Pin a tab from its context menu or press Ctrl+Alt+P. Click its diamond to return to the pinned folder.
- Select multiple items and press F2 to preview a batch rename with prefixes, suffixes and numbering. Ctrl+Z undoes the batch.
- Press Ctrl+L for recent folders and live path suggestions. Use F4 or the terminal button to open a shell here.
- Press Ctrl+J to see transfers across tabs and panes, check speed, cancel a job or remove a queued item.
- Choose Folder Icon from a folder’s context menu. Drag the sidebar or preview edge to resize it. Double-click the edge to reset.
- Press Ctrl+I for ownership, permissions, timestamps and storage details. Folder allocation covers the directory itself.
- See staged (+), modified (M) and untracked (?) Git indicators. Disable them in Settings.
- Open Settings → About Folio+ to see the version, project links and update status. Optional daily checks read the public GitHub VERSION file. Install updates manually.
- Try the compact toolbar, thumbnail fades, themed file badges, grouped menus and shortcuts in empty folders.

## 1.3.0-rc1 · Productivity update (release candidate)

- Drag files across tabs, reorder tabs, and reopen closed tabs with Ctrl+Shift+T.
- Optionally restore the last window at startup.
- Undo recent file operations directly from a notification.
- Collapse sidebar sections, preview images on folders, and choose from three view densities.

## 1.2.0-rc1 · Release candidate

- Middle-click a tab to close it while keeping the final tab open. Use the house button beside Up to return to Home.
- Choose Classic, Modern or Monochrome. Set per-folder palette colors from the context menu.
- Open independent tabs and an optional inspector. Browse frequent folders and recent files from Dashboard.
- Reorder Favorites, including direct children of Home. See selected file sizes and free storage.
- Toggle single-click opening, motion, startup Dashboard and the status bar in Settings.
- Adds a tested installer rollback path, archived binaries and Arch packaging.
- Based on Folio 0.8.7. Existing custom folder colors are keyed by path. Moving a folder does not move its color.
