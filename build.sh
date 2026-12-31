#!/usr/bin/env bash
# Builds the engine as Otter ships it, from the fork of PocketNT in source/ (a submodule):
#   jniLibs/arm64-v8a/lib*.so            the Android programs
#   assets/flutter_assets/windows/*      the Windows programs that go into C:\Windows
# Needs the Android NDK, CMake, Ninja, Zig 0.17.0 (`pip install ziglang==0.17.0`, or ZIG=...)
# and llvm-mingw 20261215 (LLVM_MINGW=<its folder>), for the drivers of 64-bit PC programs.
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
sdk="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
export ANDROID_NDK_HOME="${NDK:-$sdk/ndk/28.2.13676358}"
[[ -d "$ANDROID_NDK_HOME" ]] || { echo "Set NDK to the Android NDK" >&2; exit 1; }
if [[ -n "${ZIG:-}" ]]; then PATH="$(dirname "$ZIG"):$PATH"; fi
if [[ -n "${LLVM_MINGW:-}" ]]; then PATH="$PATH:$LLVM_MINGW/bin"; fi
export POCKETNT_REQUIRE_ARM64EC=1
command -v zig >/dev/null || { echo "Zig is missing; see README.md" >&2; exit 1; }

[[ -f source/scripts/build_kernel.sh ]] || { echo "The source is missing: git submodule update --init" >&2; exit 1; }
[[ -z "$(git -C source status --porcelain)" ]] || { echo "source/ has changes that aren't committed" >&2; exit 1; }

# A copy of the commit, so that source/ stays as it is.
rm -rf build
tree=$here/build/PocketNT
mkdir -p "$tree"
git -C source archive HEAD | tar -x -C "$tree"
"$tree/scripts/build_kernel.sh"
"$tree/scripts/build_shell.sh"
"$tree/scripts/build_driver.sh"

strip="$(ls "$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin/llvm-strip | head -1)"
libs=$here/jniLibs/arm64-v8a; windows=$here/assets/flutter_assets/windows
rm -rf "$here/jniLibs" "$here/assets"; mkdir -p "$libs" "$windows"
for name in pocketnt pntgpu pntsound pntsetup; do
  "$strip" --strip-debug -o "$libs/lib$name.so" "$tree/build/android/$name"
done
for name in pntshell.exe pnt{d3d,audio,sxs,ui,gl}{,64,32}.dll; do
  cp "$tree/build/guest/$name" "$windows/"
done
find jniLibs assets -type f | LC_ALL=C sort | xargs shasum -a 256 > built.sha256
rm -rf build
