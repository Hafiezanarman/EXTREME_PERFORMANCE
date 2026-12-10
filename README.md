# EXTREME PERFORMANCE

A conservative Magisk / KernelSU / KernelSU Next / APatch module by CJ7xGAMING. Version v1.0.6, module ID `extreme_performance`.

## What it does

The `service.sh` hook launches a single low-frequency monitoring daemon in `engine/daemon.sh`; it prevents duplicate loops and restores saved tunables on a graceful stop. The launcher detects manager-provided BusyBox from Magisk, KernelSU, or APatch and runs the daemon through its shell when available, with Android `/system/bin/sh` as fallback. No BusyBox binary is bundled or downloaded. The daemon discovers CPU frequency policies, governors, selected GPU interfaces, RAM/PSI/swap, scheduler indicators and block queue settings. It logs device telemetry to `/data/local/tmp/extreme_performance.log` once every `TELEMETRY_CYCLES` polls (about five minutes by default) while checking the foreground game every `POLL_SECONDS` (20 seconds by default).

The only tuning currently implemented is a bounded `schedutil/rate_limit_us` value when that exact policy interface exists and is writable. Every changed value is backed up and verified, and game profile exit restores the backup. No frequency, voltage, thermal, LMKD, memory reclaim, GPU, storage or OEM power controls are modified.

The default BALANCED profile makes no sysfs writes. PERFORMANCE, EXTREME and GAMING only affect discovered schedutil rate limit interfaces. BATTERY SAVER leaves OEM defaults untouched. The names are profile selections, not promises of a specific FPS or battery gain. Actual results depend on kernel implementation and device thermal behavior.

## WebUI

KernelSU family and APatch managers expose a root JavaScript bridge (`ksu.exec`) to module WebUI pages. When that bridge is present, the bundled Device Console runs the module's own `action.sh` as root and displays the real output:

- Live status from `action.sh status`, refreshed on demand and about every 45 seconds while the page is visible.
- Direct profile selection and apply (`BALANCED`, `PERFORMANCE`, `EXTREME`, `GAMING`, `BATTERY_SAVER`).
- A 120-line module log tail from `action.sh log 120`.
- Restore (`action.sh restore`) and daemon stop (`action.sh stop`), each with a two-tap confirmation.
- Honest error output and exit codes; the page never invents device readings.

The supplied `banner.png` is displayed as a responsive hero at the top of the page. It was already inside `webroot/` in earlier releases but the redesigned Device Console did not reference it; v1.0.5 restored the banner without changing any tuning behavior. v1.0.6 restyles the whole console as a dark purple glass interface with translucent blurred panels, violet accents and a matching banner frame.

If the root bridge is unavailable (for example when `index.html` is opened in a normal browser), the page automatically falls back to read-only mode and keeps the prepared-command copy button. Magisk has no built-in module WebUI; install a compatible host such as KsuWebUI Standalone to open this page with the same root bridge, or use the module's Action screen. `action.sh status` is read-only and does not add duplicate detection lines to the log.

## v1.0.6 highlights

- Restyled the WebUI as a dark purple glass console: deep violet background glows, translucent blurred panels, lavender typography and violet/magenta accents.
- Updated every control state to match the theme, including live/offline bridge indicators, selected profiles, consoles, buttons, tags, toast and scrollbars.
- Kept the banner hero and all profile, restore, stop, log and status behavior unchanged from v1.0.5.
- Bumped `versionCode` to 106.

## v1.0.5 highlights

- Restored the EXTREME PERFORMANCE banner at the top of the WebUI; the file was present in `webroot/` but never referenced by the page.
- Added responsive banner sizing and spacing for desktop and mobile layouts.
- Kept all profile, restore, stop, log and status behavior unchanged from v1.0.4.
- Bumped `versionCode` to 105.

## v1.0.4 highlights

- Made the WebUI interactive through the `ksu.exec` root bridge instead of a read-only dashboard; this works in KernelSU/APatch and in KsuWebUI Standalone on Magisk.
- Added live status, direct profile apply, log tail, restore and stop controls, with two-tap confirmation for destructive actions.
- Added automatic read-only fallback when no root bridge is exposed to the WebView.
- Stopped `action.sh status` from repeating detection logs, so WebUI refreshes stay lightweight.
- Kept every apply/restore path on the module's existing validated write and backup engine.
- Bumped `versionCode` to 104.

## Magisk update notifications

`module.prop` points Magisk to `update.json`. The JSON advertises version v1.0.6 (versionCode 106), and the ZIP URL points to the repository root. For Magisk to retrieve it, publish both `update.json` and `EXTREME_PERFORMANCE-v1.0.6.zip` on the repository default branch. Future releases must increase `versionCode`, update the JSON, and replace the ZIP at the advertised URL.

## Install

1. Flash `EXTREME_PERFORMANCE-v1.0.6.zip` in Magisk, KernelSU / KernelSU Next, or APatch. Flashing over an older version restores its saved values before replacing files.
2. Reboot.
3. Open the module WebUI (KernelSU/APatch, or KsuWebUI Standalone on Magisk) or use the Action button for status, profile selection, log tail, stopping the daemon, or restoring backed-up values.
4. Inspect `/data/local/tmp/extreme_performance.log` for the daemon's own telemetry.

Enable/disable automatic game profile detection in `config/settings.conf`. Recognized package IDs are listed in `config/whitelist.conf`.

## Uninstall

Run `action.sh restore` (or the WebUI Restore button) before disabling the module in its manager, because managers do not run module shell hooks when a module is merely disabled. For removal, use the manager's uninstall action and reboot. `uninstall.sh` stops the daemon and restores backed-up values before removal. The manager should run module uninstall scripts before deleting the module directory. For manual cleanup while still installed, run `sh /data/adb/modules/extreme_performance/action.sh restore` as root.

## Compatibility

Designed for ARM64 Android 12–17 with Magisk, KernelSU family, or APatch module layouts. It uses Android toolbox/BusyBox utilities (`awk`, `cat`, `find`, `getprop`, `dumpsys`, `sleep`). Exact module-manager behavior and kernel interfaces vary. Missing interfaces are skipped; nothing assumes a GPU driver or vendor-specific sysfs path. WebUI controls require a host that exposes `ksu.exec` (KernelSU, APatch, or KsuWebUI Standalone on Magisk); otherwise the page stays read-only. No device matrix has been independently certified.

## Diagnostics

Run `sh tests/diagnostics.sh` as root while installed. It reports required files, root, ABI, Android API, kernel, daemon state and log presence without changing tunables. `tests/syntax_check.sh` checks shell syntax on a host with `sh` and does not exercise Android interfaces.
