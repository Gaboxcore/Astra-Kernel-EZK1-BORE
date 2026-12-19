<h1 align="center">Astra Kernel</h1>
<p align="center">Samsung Galaxy S24 Ultra · SM-S928B</p>

<p align="center">
  <img alt="Firmware EZK1" src="https://img.shields.io/badge/Firmware-EZK1-465B9B?style=flat">
  <img alt="Linux 6.1.162" src="https://img.shields.io/badge/Linux-6.1.162-465B9B?style=flat">
  <img alt="APatch" src="https://img.shields.io/badge/Root-APatch-465B9B?style=flat">
  <img alt="BORE" src="https://img.shields.io/badge/Scheduler-BORE-465B9B?style=flat">
</p>

<p align="center">
  <a href="#español">Español</a> · <a href="#english">English</a> ·
  <a href="https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1">Releases</a>
</p>

## Español

> [!CAUTION]
> Usa el ZIP solo en un Galaxy S24 Ultra **SM-S928B** con la compilación **S928BXXS6EZK1**. Antes de flashear, haz una copia de seguridad y ten a mano la imagen de arranque original.

### Acerca de

Astra Kernel es un kernel para el Galaxy S24 Ultra basado en el código fuente de Samsung para EZK1, con Linux 6.1.162, el planificador BORE 5.1.0 y soporte para APatch.

### Características

- **APatch** aplicado localmente para gestionar el acceso root.
- **BORE** como planificador de CPU.
- **ZIP flasheable por TWRP** para la instalación.

### Instalación

1. Comprueba el número de modelo y de compilación en los ajustes del teléfono.
2. Descarga el ZIP para TWRP desde el [release de Astra EZK1](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1).
3. Extrae la imagen de la carpeta `APatch/` y parchéala con APatch Manager. Guarda la salida como `astra_apatch_patched.img` junto al ZIP.
4. Flashea el ZIP desde TWRP siguiendo las instrucciones del release.

### Compatibilidad

| Modelo | Compilación |
| --- | --- |
| Galaxy S24 Ultra · SM-S928B | `S928BXXS6EZK1` |

### Créditos

- [Samsung Open Source](https://opensource.samsung.com/) — código fuente base.
- [Equipo de APatch](https://github.com/bmax121/APatch) — APatch.
- [firelzrd](https://github.com/firelzrd/bore-scheduler) — planificador BORE.
- [Team Win](https://twrp.me/about/) — entorno de recuperación TWRP. [Créditos por archivo y componente](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1#credits--créditos).

## English

> [!CAUTION]
> Use this ZIP only on a Galaxy S24 Ultra **SM-S928B** running build **S928BXXS6EZK1**. Back up your data and keep a copy of the original boot image before flashing.

### About

Astra Kernel is a Galaxy S24 Ultra kernel built from Samsung's EZK1 sources with Linux 6.1.162, the BORE 5.1.0 scheduler, and APatch support.

### Features

- **APatch** applied locally for root access management.
- **BORE** CPU scheduler.
- **TWRP-flashable ZIP** for installation.

### Installation

1. Check the model and build number in your phone settings.
2. Download the TWRP ZIP from the [Astra EZK1 release](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1).
3. Extract the image from the `APatch/` folder and patch it with APatch Manager. Save the result as `astra_apatch_patched.img` next to the ZIP.
4. Flash the ZIP in TWRP using the release instructions.

### Supported device

| Model | Build |
| --- | --- |
| Galaxy S24 Ultra · SM-S928B | `S928BXXS6EZK1` |

### Credits

- [Samsung Open Source](https://opensource.samsung.com/) — base kernel sources.
- [APatch team](https://github.com/bmax121/APatch) — APatch.
- [firelzrd](https://github.com/firelzrd/bore-scheduler) — BORE scheduler.
- [Team Win](https://twrp.me/about/) — TWRP recovery. [File and component credits](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1#credits--créditos).

---

## Preparar y compilar

Hace falta Linux x86-64, Git, curl, GNU tar, patch, Python 3, Make, GCC de host,
binutils, bc, bison, flex, cpio, OpenSSL y las cabeceras de desarrollo de OpenSSL y
libelf. La compilación de referencia usa **Android Clang r487747c** (17.0.2),
LLD 17.0.2 y Pahole 1.23 para BTF.

```sh
./scripts/prepare-source.sh
ASTRA_CLANG_BIN=/ruta/clang-r487747c/bin ./scripts/build.sh
```

El árbol generado queda en **source/** y la imagen de kernel ARM64 en
**out/arch/arm64/boot/Image**. Ese archivo es la salida de Kbuild. Para instalarlo
hace falta integrarlo en un contenedor Samsung boot.img que corresponda al
dispositivo y, si se usa APatch, parchear ese contenedor con el gestor del
propietario.

Si ya tienes el checkout de la revisión indicada abajo, usa
`ASTRA_BASE_TREE=/ruta/Samsung_Kernels ./scripts/prepare-source.sh`. También
puedes indicar el tarball con **ASTRA_BASE_ARCHIVE**. El script prepara un árbol
nuevo y conserva el checkout de origen.

**JOBS** ajusta el paralelismo. **ASTRA_OUT** cambia el directorio de compilación.
**ASTRA_HOST_INCLUDE** y **ASTRA_HOST_LIB** sirven para dependencias de host fuera
de las rutas normales. BTF requiere que pahole esté en PATH.

## Fuentes y alcance

| Componente | Procedencia |
| --- | --- |
| Base Samsung | [WildKernels/Samsung_Kernels](https://github.com/WildKernels/Samsung_Kernels/tree/d4f51dbc66e834d38ed59916b5bd9a6c5edbf25c), rama SM-S928B-Oneui9 |
| Actualización EZK1 | Archivos comunes seleccionados del delta oficial de Samsung S928BXXS6EZK1_kernel.tar.gz |
| Optimizaciones | [WildKernels/kernel_patches](https://github.com/WildKernels/kernel_patches/tree/70c394f16d82b0f85a4f07617630d82dde6d203c), serie en patches/series |
| BORE | [jimsterino98/bore-scheduler](https://github.com/jimsterino98/bore-scheduler/tree/d8304f91d881e9d4bb6689481457a01eae4e7f8b/patches/legacy/linux-6.1-bore) |
| NoMount | [NoMount Suite, Prism 1.36.12](https://github.com/Bouteillepleine/NoMount-Suite/tree/6bdb949c5011622d0865c45d111a98653f575d12/hookless) |
| BBG | [vc-teahouse/Baseband-guard](https://github.com/vc-teahouse/Baseband-guard/tree/48d9fdea643bcb41d204541400e9d8656b97a54f) |

El repositorio contiene el delta, la configuración y los scripts. El árbol
base se descarga al prepararlo. WALT y los módulos del fabricante se aprovisionan
con el firmware. Los cambios hechos desde Termux o desde módulos instalados en el
teléfono son ajustes de ejecución externos a esta configuración.
