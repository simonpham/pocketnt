# PocketNT for Otter

Otter's engine for Windows programs, each in an Otter window. It's based on [PocketNT](https://github.com/everettjf/PocketNT), with changes. This repository holds the exact source the programs were built from, Otter's changes to it, the script that builds them, and the builds. Otter expects it at `third_party/pocketnt`, and builds without Windows programs when it isn't there.

| | |
| --- | --- |
| Source | Commit [`b53e4227f37fec3a6cdd0336453417b43b8c1ce9`](https://github.com/everettjf/PocketNT/commit/b53e4227f37fec3a6cdd0336453417b43b8c1ce9) (2026-12-30), in `src/pocketnt-b53e4227.tar.gz`, made with `git archive` |
| Changes | [`patches/otter.patch`](patches/otter.patch), made in December 2026 |
| Toolchain | Android NDK 28.2.13676358 for the Android programs, Zig 0.17.0 for the Windows ones |
| ABI | `arm64-v8a`. Windows' files need memory pages of 4 KB |

`src/SHA256SUMS` lists the source and `built.sha256` the builds. No part of Windows is in here: Otter downloads it from Microsoft when the person asks for it.

## What Otter changes

- **One title bar.** A window that Otter shows leaves out the title bar Windows draws, since the Otter window has one. The engine tells Otter which windows draw their own, so Otter can leave out its bar there, and which windows have just one size.
- **Tiny programs.** A program that never said it knows of sharp screens, and lays out its window in pixels, comes out tiny. The engine tells Otter how much larger to show it.
- **Dialogs in sight.** Windows puts message boxes in the middle of the screen. A dialog that would be outside its program's window goes to the middle of that instead, and a window of fixed size makes room for it.
- **The program's own title bar.** Dragging it moves the Otter window, and its maximize button maximizes that.
- **File Explorer** is in the list of programs, with its icon.
- **The keyboard.** Programs made with Flutter keep a hidden text cursor all the time. It no longer counts as a place where text goes, so the on-screen keyboard opens in a text field and not at each tap.

`kernel/src/win32k/host.cpp` describes the two lines this adds to what the engine says, `b` and `r`.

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

With the NDK, CMake, Ninja and Zig 0.17.0 (`pip install ziglang==0.17.0`, or `ZIG=<path>`):

```sh
./build.sh
```

It checks the source against `src/SHA256SUMS`, applies `patches/otter.patch`, builds everything and rewrites `built.sha256`.

## License

PocketNT is free software under the GNU General Public License, version 3: see [LICENSE](LICENSE). Its [additional terms](ADDITIONAL-TERMS.md) keep its name and icon out of the license. Otter isn't PocketNT, and PocketNT's authors neither made, checked nor support it.
