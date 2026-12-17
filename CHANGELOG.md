# Release notes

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
