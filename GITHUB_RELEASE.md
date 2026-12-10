## EXTREME PERFORMANCE v1.0.1

Hardware-aware and reversible Android root performance management by CJ7xGAMING.

- Target: ARM64, Android 12–17, Magisk / KernelSU / KernelSU Next / APatch
- Detects CPU policies, selected GPU interfaces, memory pressure and swap, scheduler indicators, and block queue settings
- Uses manager-provided BusyBox when available, with Android shell fallback
- Runs a single monitoring daemon, validates supported writes, backs up changed values, and restores saved values after gaming or graceful stop
- Includes dark-purple glass WebUI with banner and vector logo
- Keeps thermal safeguards, voltage, GPU and OEM power behavior untouched
- Adds Magisk update metadata through `update.json`

The default BALANCED profile does not write tuning values. Other profiles only adjust a discovered writable schedutil rate-limit interface within validated bounds. No FPS unlock or universal performance gain is claimed.

Flash `EXTREME_PERFORMANCE-v1.0.1.zip` from your root manager, reboot, then review `/data/local/tmp/extreme_performance.log`.
