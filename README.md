# EXTREME PERFORMANCE

A conservative Magisk / KernelSU / KernelSU Next / APatch module by CJ7xGAMING. Version v1.0.2, module ID `extreme_performance`.

## What it does

The `service.sh` hook launches a single low-frequency monitoring daemon in `engine/daemon.sh`; it prevents duplicate loops and restores saved tunables on a graceful stop. The launcher detects manager-provided BusyBox from Magisk, KernelSU, or APatch and runs the daemon through its shell when available, with Android `/system/bin/sh` as fallback. No BusyBox binary is bundled or downloaded. The daemon discovers CPU frequency policies, governors, selected GPU interfaces, RAM/PSI/swap, scheduler indicators and block queue settings. It logs observed hardware values to `/data/local/tmp/extreme_performance.log`. The only tuning currently implemented is a bounded `schedutil/rate_limit_us` value when that exact policy interface exists and is writable. Every changed value is backed up and verified, and game profile exit restores the backup. No frequency, voltage, thermal, LMKD, memory reclaim, GPU, storage or OEM power controls are modified.

The default BALANCED profile makes no sysfs writes. PERFORMANCE, EXTREME and GAMING only affect discovered schedutil rate limit interfaces. BATTERY SAVER leaves OEM defaults untouched. The names are profile selections, not promises of a specific FPS or battery gain. Actual results depend on kernel implementation and device thermal behavior.

## v1.0.2 highlights

- Redesigned the WebUI as a responsive Device Console with a profile-command helper, clearer monitoring scope, and improved mobile/accessibility behavior.
- Added `action.sh status` with real CPU policy, GPU interface, RAM/PSI, scheduler and storage readings, plus `action.sh log [lines]`.
- Fixed Magisk module detection by adding the required `#MAGISK` marker to `updater-script`.
- The installer now runs `customize.sh` so the version banner and compatibility note are shown.
- Version code bumped to 102.

## Magisk update notifications

`module.prop` points Magisk to `update.json`. The JSON advertises version v1.0.2 (versionCode 102), and the ZIP URL points to the repository root. For Magisk to retrieve it, publish both `update.json` and `EXTREME_PERFORMANCE-v1.0.2.zip` on the repository default branch. Future releases must increase `versionCode`, update the JSON, and replace the ZIP at the advertised URL.

## Install

1. Flash `EXTREME_PERFORMANCE-v1.0.2.zip` in Magisk, KernelSU / KernelSU Next, or APatch.
2. Reboot.
3. Inspect `/data/local/tmp/extreme_performance.log`. Use the module Action button for status, profile selection, log tail, or restoring backed-up values.

Enable/disable automatic game profile detection in `config/settings.conf`. Recognized package IDs are listed in `config/whitelist.conf`.

## WebUI

Managers that support module WebUI (KernelSU family and APatch) can open the bundled Device Console. It is intentionally read-only: Android WebView does not grant it sysfs or privileged log access, so it does not invent device readings. It shows the monitoring scope and prepares the exact `action.sh profile` command to copy. Real status and logs are available from the Action screen (`action.sh status` and `action.sh log`).

## Uninstall

Run `action.sh restore` before disabling the module in its manager, because managers do not run module shell hooks when a module is merely disabled. For removal, use the manager's uninstall action and reboot. `uninstall.sh` restores backed-up values before removal. The manager should run module uninstall scripts before deleting the module directory. For manual cleanup while still installed, run `sh /data/adb/modules/extreme_performance/action.sh restore` as root.

## Compatibility

Designed for ARM64 Android 12–17 with Magisk, KernelSU family, or APatch module layouts. It uses Android toolbox/BusyBox utilities (`awk`, `cat`, `find`, `getprop`, `dumpsys`, `sleep`). Exact module-manager behavior and kernel interfaces vary. Missing interfaces are skipped; nothing assumes a GPU driver or vendor-specific sysfs path. No device matrix has been independently certified.

## Diagnostics

Run `sh tests/diagnostics.sh` as root while installed. It reports required files, root, ABI, Android API, kernel, and log presence without changing tunables. `tests/syntax_check.sh` checks shell syntax on a host with `sh` and does not exercise Android interfaces.
