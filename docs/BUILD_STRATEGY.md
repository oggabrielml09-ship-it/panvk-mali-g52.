# Build strategy and compatibility notes

## Chosen upstream base

The most relevant public reference is **soulexit/panvk-kirin990**, not a generic Turnip package:

- It targets stock Mali `mali_kbase` on Bifrost.
- It reports a tested Mali-G52 MC2 device using Helio G80 (Vivo V21s).
- Its published source recipe uses Mesa commit `a379b735`, a Zenithblue PanVK-Kbase patch series, and Soulexit's own patches.
- Its build guide uses Android NDK r30, Meson, Ninja, LLVM/Clang and helper scripts.

This is much closer to the Hot 50i than an Adreno/Turnip driver. It is still not proof that a build will work on Helio G81.

## Why we are not copying a random ZIP

The Hot 50i's exact kernel and Kbase UAPI have not been identified. The tested G52 phone documented upstream uses Android 13, Linux 4.14 and Kbase JM 11.27. The Hot 50i is Android 14, and its kernel/UAPI may differ.

The other public G52/JM prototype currently documents a Xiaomi Redmi 13C target and contains a patch helper with an absolute Termux path hardcoded for that developer's machine. That helper must not be run unchanged against this project.

## Reproducible upstream build outline

The upstream build guide currently describes this sequence:

```sh
export ANDROID_NDK_ROOT=/path/to/android-ndk-r30
scripts/prepare-tree.sh work
scripts/build-android.sh work <version>
scripts/build-tests.sh work
```

The prepared tree is Mesa plus the upstream base and patch series. This project must pin exact source commits and verify every patch applies cleanly before using this sequence. The upstream helper scripts and patch series have not been copied into this repository yet.

## Required device-specific checks

1. Record the Hot 50i kernel release.
2. Identify Kbase JM UAPI version and available ioctl behavior.
3. Confirm the loader/driver package ABI expected by the GTA launcher.
4. Build AArch64 Android libraries against the matching upstream source.
5. Run Vulkan enumeration and the upstream GPU self-tests on the Hot 50i.
6. Test presentation and synchronization in the same launcher used by the game.
7. Compare frame-time distributions against the currently installed Soulexit 1.0.004 driver.

## Performance expectations

A newer driver may reduce CPU overhead, improve shader compilation or avoid compatibility fallbacks. It cannot add GPU cores, memory bandwidth or physical RAM. GTA V may remain limited by the Helio G81, Mali-G52 MC2, 4 GB RAM, game port, or CPU translation layer. A driver release will not promise a fixed FPS increase.

## Release gate

No ZIP is marked ready until:
- the exact source revision and patch hashes are recorded;
- the build succeeds reproducibly;
- Vulkan self-tests pass on the target device;
- the launcher loads the library;
- a real game test completes without driver crash or device instability;
- a fallback/recovery path is documented.
