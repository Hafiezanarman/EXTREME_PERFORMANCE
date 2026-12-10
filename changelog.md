# Changelog

## v1.0.6 — 2026-12-11

- Restyled the WebUI as a dark purple glass console: deep violet background glows, translucent blurred panels, lavender typography and violet/magenta accents.
- Updated live/offline bridge indicators, profile selection, consoles, buttons, tags, toast and scrollbars to the new theme.
- Kept the banner hero and all profile, restore, stop, log and status behavior unchanged from v1.0.5.
- Bumped `versionCode` to 106 and refreshed README/release metadata.

## v1.0.5 — 2026-12-11

- Restored the supplied EXTREME PERFORMANCE banner at the top of the WebUI. The file was already in `webroot/` but the redesigned page never referenced it.
- Added responsive banner sizing for desktop and mobile layouts.
- Kept all profile, restore, stop, log and status behavior unchanged from v1.0.4.
- Bumped `versionCode` to 105 and refreshed README/release metadata.

## v1.0.4 — 2026-12-11

- Made the WebUI interactive through the KernelSU/APatch `ksu.exec` root bridge; KsuWebUI Standalone provides the same bridge on Magisk.
- Added live status, direct profile apply, a 120-line log tail, restore and daemon stop controls.
- Added two-tap confirmation for restore and stop instead of relying on WebView dialogs.
- Added automatic read-only fallback when the WebView has no root bridge.
- Removed duplicate detection logging from `action.sh status`, keeping WebUI refreshes lightweight.
- Added WebUI root-bridge detection, error/exit-code display and short status summaries.
- Bumped `versionCode` to 104 and refreshed README/release metadata.

## v1.0.3 — 2026-12-11

- Fixed the backup parser bug that prevented any schedutil rate-limit change from being applied in v1.0.2.
- Made upgrades safe: the installer stops the previous daemon and restores its backed-up values before replacing module files.
- Game detection now matches only the resumed/focused activity instead of the whole activity dump, avoiding false GAMING sessions from recent-task history.
- `restore_all` now keeps entries that could not be written and retries them later instead of dropping the backup.
- Reduced telemetry log writes to every 15 poll cycles (~5 minutes) while game detection remains at 20 seconds; both values are configurable.
- Made module path resolution work when entry scripts are launched from a relative path.
- Expanded `action.sh status` with daemon state, CPU scaling limits, GPU available frequencies, block devices and swap, and added `action.sh stop`.
- Added post-write reversion on validation failure and an upgrade-safe standalone installer.
- Bumped `versionCode` to 103 and refreshed README/release metadata.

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
