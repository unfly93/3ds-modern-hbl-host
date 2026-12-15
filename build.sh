#!/usr/bin/env bash
set -euo pipefail
export DEVKITPRO="${DEVKITPRO:-/opt/devkitpro}"
export DEVKITARM="${DEVKITARM:-$DEVKITPRO/devkitARM}"
export CTRULIB="${CTRULIB:-$DEVKITPRO/libctru}"
export PATH="$DEVKITPRO/tools/bin:$DEVKITARM/bin:/usr/local/bin:$PATH"
DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$DIR/build"
arm-none-eabi-gcc -Os -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft   -I"$CTRULIB/include" "$DIR/source/main.c" -specs=3dsx.specs -L"$CTRULIB/lib" -lctru -o "$DIR/build/host.elf"
WAV="$DIR/resources/silent.wav"
[ -f "$DIR/resources/banner.wav" ] && WAV="$DIR/resources/banner.wav"
bannertool makebanner -i "$DIR/resources/banner.png" -a "$WAV" -o "$DIR/build/host.bnr"
bannertool makesmdh -s "${1:-Homebrew Launcher}" -l "${2:-Homebrew Launcher (Rosalina Host)}" -p "Luma3DS Host"   -i "$DIR/resources/icon.png" --flags visible,ratingrequired,recordusage   --cero 153 --esrb 153 --usk 153 --pegigen 153 --pegiptr 153 --pegibbfc 153 --cob 153 --grb 153 --cgsrr 153   -o "$DIR/build/host.icn"
makerom -f cia -o "$DIR/hbl_host_modern.cia" -elf "$DIR/build/host.elf" -rsf "$DIR/resources/host.rsf"   -icon "$DIR/build/host.icn" -banner "$DIR/build/host.bnr" -exefslogo -ver 1072
ls -lh "$DIR/hbl_host_modern.cia"
