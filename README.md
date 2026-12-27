<p align="center"><img src="assets/astra-kernel-banner.png" alt="Astra Kernel for Samsung Galaxy S24 Ultra" width="1080"></p>

# Astra Kernel for Samsung Galaxy S24 Ultra

> [!IMPORTANT]
> **One UI 9 only.** Astra Kernel Stock CPU is intended for the **Galaxy S24 Ultra (SM-S928B)** across One UI 9 firmware versions, including EZK1 and EZL1. No EZL1-only firmware restriction applies. Compatibility with every individual firmware build has not been exhaustively tested.

<p align="center">
  <img alt="One UI 9" src="https://img.shields.io/badge/One%20UI-9-465B9B?style=flat">
  <img alt="Linux 6.1.162" src="https://img.shields.io/badge/Linux-6.1.162-465B9B?style=flat">
  <img alt="APatch" src="https://img.shields.io/badge/Root-APatch-465B9B?style=flat">
  <img alt="BORE" src="https://img.shields.io/badge/Scheduler-BORE-465B9B?style=flat">
</p>

<p align="center">
  <a href="#ezl1-stock-cpu--250-hz-december-23-2026">EZL1 Stock CPU</a> · <a href="#features-ezk1">EZK1 Features</a> · <a href="#zram-multi-comp">ZRAM Multi-Comp</a> · <a href="#installation-ezk1">EZK1 Installation</a> · <a href="https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-multicomp">Multi-Comp release</a> · <a href="https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1">Original BORE release</a>
</p>

## EZL1 Stock CPU · 250 Hz (December 23, 2026)

**Galaxy S24 Ultra SM-S928B (e3q) · One UI 9 only · Linux 6.1.162 ARM64.**

EZL1 is the build base, not a firmware requirement. Stock CPU compatibility extends to One UI 9, including EZK1.

This Astra variant uses **stock Samsung CPU frequencies and frequency limits**, retaining original CPUFreq and CPU idle behavior, as well as BORE 5.1, a 250 Hz tick, NoMount Prism, Baseband Guard, ZRAM Multi-Comp, BBRv3, built-in RFKILL, NTSync and APatch 11307 / KernelPatch 0.14.0. It is not a fully stock kernel. WALT is provided by the vendor; effective frequency limits depend on runtime QoS.

- Recovery package: `Astra_EZL1_StockCPU_250Hz_BORE_Multicomp_APatch_TWRP_OFOX_NO_BACKUP.zip`.
- The installer preserves Astra's banner, stages and checks the Boot image, and verifies the written partition. It does not mount or decrypt Data or create an automatic Boot backup. The APatch Manager 11307 APK is included for manual installation.
- **Make a manual Boot backup before flashing** and keep a working Boot image accessible in recovery. Confirm the device model and One UI 9 before flashing.
- ZIP SHA-256: `e6079317bde887f76c812d631349ffce86ea61bfc557aaca51432565509ffda7`.
- Boot SHA-256: `d9e324667d9fc09bc9cb82170b6331163797913cd1b160ec9b849b1fba1196b7`.

The Stock CPU package was rebuilt and its ZIP integrity checked. The maintainer reports that this kernel also works on EZK1. Other One UI 9 firmware builds and individual radio/CPU behavior have not been exhaustively validated. The known working no-backup recovery installer is retained. The corresponding config, ABI whitelist, public Samsung module certificate and CPU-revert reference patch are bundled in the ZIP.

**Download:** [EZL1 Stock CPU 250 Hz release](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezl1-stockcpu-250hz) · [Flashable ZIP](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/download/ezl1-stockcpu-250hz/Astra_EZL1_StockCPU_250Hz_BORE_Multicomp_APatch_TWRP_OFOX_NO_BACKUP.zip). Published as the latest release on December 27, 2026.

**Optional companion app:** [Astra Kernel Manager 0.1.4 (APK)](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/download/ezl1-stockcpu-250hz/Astra_Kernel_Manager_0_1_4_Aviso_Unico_TEST.apk), with CPU governor management and Adaptive Boost handling. Install separately after booting Android.

Existing EZK1 releases remain available below. The source-build instructions and detailed features below describe the original EZK1 builds, not the EZL1 Stock CPU configuration.

## Features (EZK1)

- **CPU scheduling.** BORE 5.1.0 and a 100 Hz kernel tick.
- **Performance tuning.** CPU, memory, storage I/O, and networking optimizations from [WildKernels](https://github.com/WildKernels/kernel_patches/tree/70c394f16d82b0f85a4f07617630d82dde6d203c), with credit to the authors of the individual patches.
- **Memory and storage.** Multi-gen LRU and F2FS compression.
- **Networking.** CUBIC by default, BBRv3 available, and IP sets enabled.
- **Drivers.** NoMount Prism 1.36.12, Baseband Guard, and NTSync are built in. RFKILL is a module.

## Compatibility (EZK1)

| Device | One UI | Firmware | Kernel | KMI |
| --- | --- | --- | --- | --- |
| Samsung Galaxy S24 Ultra **SM-S928B** | **One UI 9 only** | **S928BXXS6EZK1** | Linux **6.1.162 ARM64** | **android14-11** |

> [!CAUTION]
> Confirm the phone runs One UI 9 on the listed model and firmware before installing. Back up **Boot** in TWRP and keep a working boot image available.

## ZRAM Multi-Comp

The current source includes built-in ZRAM and zsmalloc. Samsung RAM Plus still
sets up the swap device. LZO-RLE is the primary compressor and Zstd is prepared
as a secondary compressor on `zram0`. Recompression is manual. The driver
defaults to 128 page attempts and 16,384 examined slots per request.

The kernel trusts the public module-signing certificate from the Samsung
EZK1 Boot image. Module signature verification and GKI symbol protection
remain enabled. This restores the ability to load the OEM radio modules.

The SM-S928B running S928BXXS6EZK1 passed boot, Wi-Fi, Bluetooth, RAM Plus, and
a Zstd recompression test. In that pass, 123 of 128 pages became smaller and
182,564 bytes of compressed payload were saved.

## Installation (EZK1)

Download the [Multi-Comp recovery ZIP](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-multicomp) for SM-S928B on
One UI 9 and S928BXXS6EZK1 with an unlocked bootloader. Install the ZIP directly in
OrangeFox or TWRP. It includes the Boot image patched with APatch 11307 and
uses the official manager signature for authorization. The installer saves
and verifies the previous Boot before writing.

The [original BORE 5.1.0 APatch release](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1) includes the earlier ZIP
without Multi-Comp and its local APatch instructions.

## Building from source (EZK1)

Install Git, curl, GNU tar, patch, Python 3, Make, a host GCC toolchain, binutils, bc, bison, flex, cpio, OpenSSL, and the OpenSSL and libelf development headers on Linux x86-64. The reference build uses Android Clang r487747c (17.0.2), LLD 17.0.2, and Pahole 1.23 for BTF. Make sure `pahole` is on your PATH.

```sh
./scripts/prepare-source.sh
ASTRA_CLANG_BIN=/path/to/clang-r487747c/bin ./scripts/build.sh
```

The source tree is prepared in `source/`. The build produces an ARM64 kernel image at `out/arch/arm64/boot/Image`. To install a source build, package the kernel in a Samsung boot image for the target firmware, then patch it locally with APatch if needed.

Use `ASTRA_BASE_TREE=/path/to/Samsung_Kernels` when you already have the pinned checkout, or `ASTRA_BASE_ARCHIVE` to select an existing source archive. The preparation script builds a new tree and preserves the source checkout. Use `JOBS` for parallelism and `ASTRA_OUT` to set the build output directory. Set `ASTRA_HOST_INCLUDE` or `ASTRA_HOST_LIB` if your host dependencies are installed outside the default paths.

## Credits

<a href="assets/astra-kernel-logo.png"><img src="assets/astra-kernel-logo.png" alt="Astra Kernel Horizon logo" width="80"></a>

| Component | Developers and sources |
| --- | --- |
| Samsung kernel base | [Samsung Open Source](https://opensource.samsung.com/) and the [WildKernels Samsung mirror](https://github.com/WildKernels/Samsung_Kernels/tree/d4f51dbc66e834d38ed59916b5bd9a6c5edbf25c) |
| CPU, memory, storage I/O, and networking optimizations | **WildKernels** and the original authors identified in the [individual patches](patches/series). [WildKernels patch collection](https://github.com/WildKernels/kernel_patches/tree/70c394f16d82b0f85a4f07617630d82dde6d203c) |
| BORE 5.1.0 | **Masahito Suzuki (firelzrd)** and **jimsterino98** for the [Linux 6.1 patch tree](https://github.com/jimsterino98/bore-scheduler/tree/d8304f91d881e9d4bb6689481457a01eae4e7f8b/patches/legacy/linux-6.1-bore) |
| NoMount Prism | [Bouteillepleine](https://github.com/Bouteillepleine/NoMount-Suite/tree/6bdb949c5011622d0865c45d111a98653f575d12/hookless) and [maxsteeel](https://github.com/maxsteeel/nomount) |
| Baseband Guard | [vc-teahouse](https://github.com/vc-teahouse/Baseband-guard/tree/48d9fdea643bcb41d204541400e9d8656b97a54f) |
| ZRAM Multi-Comp | **Sergey Senozhatsky** and the [upstream Linux ZRAM contributors](https://lists.openwall.net/linux-kernel/2022/10/09/126) for secondary compression and recompression |
| RAM Plus and OEM module certificate | **Samsung** for the firmware's ZRAM writeback path and EZK1 public module-signing certificate |
| EZK1 ZRAM integration | **Astra Kernel (Gaboxcore)** for the backport, RAM Plus compatibility, bounded requests, the Zstd default, and testing |
| APatch and recovery | [bmax121 and APatch contributors](https://github.com/bmax121/APatch), [Team Win](https://twrp.me/about/), and the [OrangeFox Recovery contributors](https://wiki.orangefox.tech/) |
| Astra integration and installer | **Astra Kernel (Gaboxcore)** |

See the [release credits](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1#credits) for the full list by component and ZIP file.
