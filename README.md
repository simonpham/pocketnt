# PocketNT for Otter

The engine of [PocketNT](https://github.com/everettjf/PocketNT), built unchanged for Android as Otter ships it. Otter runs Windows programs with it, each in an Otter window. This repository holds the exact source the programs were built from, the script that builds them, and the builds. Otter expects it at `third_party/pocketnt`, and builds without Windows programs when it isn't there.

| | |
| --- | --- |
| Source | Commit [`738e2947162691254a822002790089e0cbcdd8dd`](https://github.com/everettjf/PocketNT/commit/738e2947162691254a822002790089e0cbcdd8dd) (2026-12-30), in `src/pocketnt-738e294c.tar.gz`, made with `git archive` |
| Toolchain | Android NDK 28.2.13676358 for the Android programs, Zig 0.17.0 for the Windows ones |
| ABI | `arm64-v8a`. Windows' files need memory pages of 4 KB |

`src/SHA256SUMS` lists the source and `built.sha256` the builds. No part of Windows is in here: Otter downloads it from Microsoft when the person asks for it.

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

It checks the source against `src/SHA256SUMS`, builds everything and rewrites `built.sha256`.

## License

PocketNT is free software under the GNU General Public License, version 3: see [LICENSE](LICENSE). Its [additional terms](ADDITIONAL-TERMS.md) keep its name and icon out of the license. Otter isn't PocketNT, and PocketNT's authors neither made, checked nor support it.
