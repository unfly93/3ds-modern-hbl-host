# 3ds-modern-hbl-host

Minimal modern Homebrew Launcher Rosalina host CIA (`000400000D921E00`) built with current `devkitARM` + `libctru`.

- Replaces legacy `*hax`-era `hblauncher_loader` / `homebrew_launcher_dummy`.
- Fixes `Arm11 loader undefined instruction (0xE0E01BF5)` crashes on modern Luma3DS.
- Full New 3DS capabilities (804MHz CPU, L2 cache, 124MB RAM, Dynarec) are patched by Luma3DS `hb:ldr` at runtime.

## Build
Run `./build.sh` (requires `devkitARM`, `libctru`, `bannertool`, `makerom`).

## Credits & Assets
- `resources/host.rsf`, `resources/icon.png`, `resources/banner.png`: from yellows8/hblauncher_loader
- `resources/silent.wav`: from libretro/RetroArch (`pkg/ctr/assets/silent.wav`)
- Companion forwarder: https://github.com/unfly93/retroarch-3dsx-forwarder
