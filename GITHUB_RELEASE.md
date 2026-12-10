## EXTREME PERFORMANCE v1.0.6

Hardware-aware and reversible Android root performance management by CJ7xGAMING.

- Target: ARM64, Android 12–17, Magisk / KernelSU / KernelSU Next / APatch
- New dark purple glass WebUI: deep violet glows, translucent blurred panels, lavender type and violet/magenta accents
- Restored EXTREME PERFORMANCE banner hero with a matching purple glass frame
- Responsive theme and banner layout for desktop and mobile
- WebUI uses the `ksu.exec` root bridge for real controls (KernelSU/APatch, or KsuWebUI Standalone on Magisk)
- Live device status, direct profile apply, log tail, restore and daemon stop
- Two-tap confirmation for restore/stop and automatic read-only fallback
- Fixed the v1.0.2 backup bug that blocked every schedutil rate-limit write
- Upgrade-safe installer stops the old daemon and restores its backups before replacing files
- Detects games from the resumed/focused activity only, not from recent-task history
- Restore keeps failed entries for a later retry instead of dropping them
- Telemetry logged about every 5 minutes; game checks every 20 seconds
- `action.sh status` is read-only and no longer duplicates detection logs
- Detects CPU policies, GPU interfaces, memory pressure and swap, scheduler indicators, and block queue settings
- Keeps thermal safeguards, voltage, GPU and OEM power behavior untouched
- Magisk update metadata through `update.json` (versionCode 106)

The default BALANCED profile does not write tuning values. Other profiles only adjust a discovered writable schedutil rate-limit interface within validated bounds. No FPS unlock or universal performance gain is claimed.

Flash `EXTREME_PERFORMANCE-v1.0.6.zip` from your root manager, reboot, then open the module WebUI or run `sh /data/adb/modules/extreme_performance/action.sh status`.
