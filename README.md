<h1 align="center"><img src="assets/astra-kernel-banner.png" alt="Astra Kernel" width="1080"></h1>
<p align="center">Samsung Galaxy S24 Ultra · SM-S928B</p>

<p align="center">
  <img alt="Firmware EZK1" src="https://img.shields.io/badge/Firmware-EZK1-465B9B?style=flat">
  <img alt="Linux 6.1.162" src="https://img.shields.io/badge/Linux-6.1.162-465B9B?style=flat">
  <img alt="APatch" src="https://img.shields.io/badge/Root-APatch-465B9B?style=flat">
  <img alt="BORE" src="https://img.shields.io/badge/Scheduler-BORE-465B9B?style=flat">
</p>

<p align="center">
  <a href="#features">Features</a> · <a href="#installation">Installation</a> · <a href="https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1">Releases</a>
</p>

## Features

- **CPU scheduling.** BORE 5.1.0 and a 100 Hz kernel tick.
- **Performance tuning.** CPU, memory, storage I/O, and networking optimizations from [WildKernels](https://github.com/WildKernels/kernel_patches/tree/70c394f16d82b0f85a4f07617630d82dde6d203c), with credit to the authors of the individual patches.
- **Memory and storage.** Multi-gen LRU and F2FS compression.
- **Networking.** CUBIC by default, BBRv3 available, and IP sets enabled.
- **Drivers.** NoMount Prism 1.36.12, Baseband Guard, and NTSync are built in. RFKILL is a module.

## Compatibility

| Device | Firmware | Kernel | KMI |
| --- | --- | --- | --- |
| Samsung Galaxy S24 Ultra **SM-S928B** | **S928BXXS6EZK1** | Linux **6.1.162 ARM64** | **android14-11** |

> [!CAUTION]
> Check the model and firmware before installing. Back up **Boot** in TWRP and keep a working boot image available.

## Installation

1. Download the TWRP ZIP from the [Astra EZK1 release](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1).
2. Extract the boot image from the ZIP's `APatch/` folder and patch it on your device with APatch Manager.
3. Save the patched image as `astra_apatch_patched.img` next to the original ZIP. Flash the ZIP in TWRP and follow the [release instructions](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1#installation).

## Building from source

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
| APatch and recovery | [bmax121 and APatch contributors](https://github.com/bmax121/APatch), and [Team Win](https://twrp.me/about/) |
| Astra integration and installer | **Astra Kernel (Gaboxcore)** |

See the [release credits](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1#credits) for the full list by component and ZIP file.
