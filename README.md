# PocketNT for Otter

Otter's engine for Windows programs, each in an Otter window. It's based on [PocketNT](https://github.com/everettjf/PocketNT), with changes. This repository holds the exact source the programs were built from, the script that builds them, and the builds. Otter expects it at `third_party/pocketnt`, and builds without Windows programs when it isn't there.

| | |
| --- | --- |
| Source | The submodule `source`: branch `otter` of [otter-nt](https://github.com/SoFluffyOS/otter-nt), our fork of PocketNT |
| Based on | PocketNT [`a9512cf2`](https://github.com/everettjf/PocketNT/commit/a9512cf2a8440f021212e385c292f47e2fb120af) (2026-12-31) |
| Changes | [Commits of their own](https://github.com/SoFluffyOS/otter-nt/compare/main...otter) on that branch, made in December 2026 and January 2027 |
| Toolchain | Android NDK 28.2.13676358 for the Android programs, Zig 0.17.0 for the Windows ones, llvm-mingw 20261215 for the graphics and sound drivers of 64-bit PC programs |
| ABI | `arm64-v8a`. Windows' files need memory pages of 4 KB |

`built.sha256` lists the builds. No part of Windows is in here: Otter downloads it from Microsoft when the person asks for it.

## What Otter changes

- **One title bar.** A window that Otter shows leaves out the title bar Windows draws, since the Otter window has one. The engine tells Otter which windows draw their own, so Otter can leave out its bar there, and which windows have just one size.
- **Tiny programs.** A program that never said it knows of sharp screens, and lays out its window in pixels, comes out tiny. The engine tells Otter how much larger to show it.
- **Sizes.** A window that gets several sizes in a row ends with the last one, and one that is drawn to its edges isn't cut off there. The engine tells Otter how small a program's window can get, so Otter can show it whole. A new scale takes effect while programs run.
- **The program's own title bar.** Dragging it moves the Otter window, and its maximize button maximizes that.
- **File Explorer** is in the list of programs, with its icon.
- **The keyboard.** Programs made with Flutter keep a hidden text cursor all the time. It no longer counts as a place where text goes, so the on-screen keyboard opens in a text field and not at each tap.
- **Games and the mouse.** A game made with SDL hides the pointer with an empty picture. That now counts as hidden, so Otter knows when a game holds the mouse. The engine also tells the size of a window without a frame, so a game's picture fills its Otter window.
- **A mouse's side buttons.** Programs get them as back and forward, as on a PC.
- **Android's emulator** runs Windows, so Otter can be tried without a phone.

`source/kernel/src/win32k/host.cpp` describes the two lines this adds to what the engine says, `b` and `r`.

## What is in here

| File | What it does |
| --- | --- |
| `jniLibs/arm64-v8a/libpocketnt.so` | Runs Windows, and shows its windows over a socket |
| `jniLibs/arm64-v8a/libpntgpu.so` | Draws with the graphics chip. `--probe` tells whether the chip fits |
| `jniLibs/arm64-v8a/libpntsound.so` | Plays sound |
| `jniLibs/arm64-v8a/libpntsetup.so` | Unpacks Microsoft's image |
| `assets/flutter_assets/windows/` | The engine's own Windows programs, which Otter copies into Windows |

The `lib*.so` files are programs, not libraries. Android only installs files with such names into an app's `nativeLibraryDir`, the one place an app may run programs from.

## Build

With the NDK, CMake, Ninja, Zig 0.17.0 (`pip install ziglang==0.17.0`, or `ZIG=<path>`) and [llvm-mingw](https://github.com/mstorsjo/llvm-mingw/releases) 20261215 (`LLVM_MINGW=<its folder>`):

```sh
./build.sh
```

It builds the commit in `source` and rewrites `built.sha256`. The Android programs carry a build ID of 20 bytes that depends on the folder they're built in, so those four sums differ when you build elsewhere. Everything else in them is the same. After cloning, `git submodule update --init` fetches the source.

To change the engine, commit to the branch `otter` of the fork and push it, move `source` to that commit, build, and commit all of it here. To take in a newer PocketNT, merge its `main` into `otter` first.

## License

PocketNT is free software under the GNU General Public License, version 3: see [LICENSE](LICENSE). Its [additional terms](ADDITIONAL-TERMS.md) keep its name and icon out of the license. Otter isn't PocketNT, and PocketNT's authors neither made, checked nor support it.
