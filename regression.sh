#!/usr/bin/env bash
# Run the Folio+ feature matrix in an isolated profile against a test build.
set -euo pipefail
build=${1:-"$HOME/.local/src/folio-finder/build"}
profile=$(mktemp -d)
trap 'rm -rf "$profile"' EXIT
export HOME="$profile" XDG_CONFIG_HOME="$profile/.config" XDG_CACHE_HOME="$profile/.cache" XDG_DATA_HOME="$profile/.local/share" XDG_STATE_HOME="$profile/.local/state" QT_QPA_PLATFORM=offscreen SHELL=/bin/bash
"$build/test_ui" folioPlusNavigation folioPlusMouseNavigation productivityTabs productivityDropAndUndo workflowControls powerControls refinementControls duplicateControls lazyClashDialogFocusesAndHandlesKeyboard viewButtonsSplitPaneAndSearchInteraction sortSaidStaysInsideANarrowPane
"$build/test_fileops" workflowBatchAndMetadata workflowGit powerTools sendBetweenPanes renameIncomingConflict refinementTools copiesAndMovesQueue queuedWorkWaitsForWorkOverTheSameItems folderSearchSkipsSymlinkedFolders
"$build/test_media" documentOpeningPreview previewerStepsThroughTheFolder thumbnailsFollowTheFreedesktopCache
"$build/test_theme_chooser" themeReadsThePalette themeFollowsTheSystemFont themeFollowsHyprlandRounding themeFollowsOmarchyTextSize
