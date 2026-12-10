# EXTREME PERFORMANCE

A conservative Magisk / KernelSU / KernelSU Next / APatch module by CJ7xGAMING. Version 1.0.1, module ID `extreme_performance`.

## What it does

The `service.sh` hook launches a single low-frequency monitoring daemon in `engine/daemon.sh`; it prevents duplicate loops and restores saved tunables on a graceful stop. The launcher detects manager-provided BusyBox from Magisk, KernelSU, or APatch and runs the daemon through its shell when available, with Android `/system/bin/sh` as fallback. No BusyBox binary is bundled or downloaded. The daemon discovers CPU frequency policies, governors, selected GPU interfaces, RAM/PSI/swap, scheduler indicators and block queue settings. It logs observed hardware values to `/data/local/tmp/extreme_performance.log`. The only tuning currently implemented is a bounded `schedutil/rate_limit_us` value when that exact policy interface exists and is writable. Every changed value is backed up and verified, and game profile exit restores the backup. No frequency, voltage, thermal, LMKD, memory reclaim, GPU, storage or OEM power controls are modified.

The default BALANCED profile makes no sysfs writes. PERFORMANCE, EXTREME and GAMING only affect discovered schedutil rate limit interfaces. BATTERY SAVER leaves OEM defaults untouched. The names are profile selections, not promises of a specific FPS or battery gain. Actual results depend on kernel implementation and device thermal behavior.

## Magisk update notifications

`module.prop` points Magisk to `update.json`. The JSON advertises version 1.0.1 (versionCode 101), and the ZIP URL points to the repository root. For Magisk to retrieve it, publish both `update.json` and `EXTREME_PERFORMANCE-v1.0.1.zip` on the repository default branch. Future releases must increase `versionCode`, update the JSON, and replace the ZIP at the advertised URL.

## Install

1. Review the source and build `EXTREME_PERFORMANCE-v1.0.1.zip` from the parent directory.
2. Flash the ZIP in Magisk, KernelSU / KernelSU Next, or APatch and reboot.
3. Inspect `/data/local/tmp/extreme_performance.log`. Use the module Action button for status, profile selection, or restoring backed-up values.

Enable/disable automatic game profile detection in `config/settings.conf`. Recognized package IDs are listed in `config/whitelist.conf`.

## Uninstall

Run `action.sh restore` before disabling the module in its manager, because managers do not run module shell hooks when a module is merely disabled. For removal, use the manager's uninstall action and reboot. `uninstall.sh` restores backed-up values before removal. The manager should run module uninstall scripts before deleting the module directory. For manual cleanup while still installed, run `sh /data/adb/modules/extreme_performance/action.sh restore` as root.

## Compatibility

Designed for ARM64 Android 12–17 with Magisk, KernelSU family, or APatch module layouts. It uses Android toolbox/BusyBox utilities (`awk`, `cat`, `find`, `getprop`, `dumpsys`, `sleep`). Exact module-manager behavior and kernel interfaces vary. Missing interfaces are skipped; nothing assumes a GPU driver or vendor-specific sysfs path. No device matrix has been independently certified.

## Diagnostics

Run `sh tests/diagnostics.sh` as root while installed. It reports required files, root, ABI, Android API, kernel, and log presence without changing tunables. `tests/syntax_check.sh` checks shell syntax on a host with `sh` and does not exercise Android interfaces.

The WebUI is a static dashboard. Android WebView does not grant it sysfs or privileged log access, so it does not invent device readings; use the action and log interfaces for actual status.
