# Changelog

## v1.0.2 — 2026-12-10

- Redesigned the WebUI as a responsive Device Console with a profile-command helper, clearer monitoring scope, and improved mobile/accessibility behavior.
- Added `action.sh status` with live CPU policy, GPU interface, RAM/PSI, scheduler and storage readings, plus `action.sh log [lines]`.
- Fixed Magisk module detection by adding the required `#MAGISK` marker to `updater-script`.
- The installer now runs `customize.sh`, so the version banner and compatibility note are displayed.
- Bumped `versionCode` to 102 and refreshed README/release metadata.

## v1.0.1 — 2026-12-10

- Added Magisk update metadata through `update.json`.
- Added manager-provided BusyBox detection with Android shell fallback.
- Added a single-instance monitoring daemon and orderly restore on graceful stop.
- Added the WebUI banner and vector logo with the dark-purple glass theme.
- Kept tuning conservative: only validated, available schedutil rate-limit interfaces can be changed.

## v1.0.0

- Initial EXTREME PERFORMANCE module source and WebUI.
- Added hardware detection, reversible CPU profile support, game detection, logging, and diagnostics.
