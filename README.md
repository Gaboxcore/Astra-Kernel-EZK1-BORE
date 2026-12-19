# Astra Kernel EZK1

Kernel para el **Samsung Galaxy S24 Ultra** basado en las fuentes abiertas de Samsung, con **BORE 5.1.0** y soporte para **APatch**.

[Ver release / View release](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1) · [Descargar ZIP para TWRP / Download TWRP ZIP](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/download/ezk1-bore-apatch-r1/Astra_Kernel_SM-S928B_EZK1_BORE_APatch_TWRP.zip)

## Compatibilidad / Compatibility

| Dispositivo / Device | Firmware | Kernel | KMI |
| --- | --- | --- | --- |
| Samsung Galaxy S24 Ultra **SM-S928B** | **S928BXXS6EZK1** | Linux **6.1.162 ARM64** | **android14-11** |

> [!IMPORTANT]
> Verifica el modelo y el firmware del teléfono antes de instalar. Haz un respaldo de **Boot** en TWRP.

---

## Características / Features

- **Planificación de CPU.** BORE 5.1.0 y frecuencia de tick de 100 Hz.
- **Memoria y almacenamiento.** LRU multigeneracional y compresión F2FS.
- **Red.** CUBIC por defecto, BBRv3 disponible y conjuntos de IP.
- **Controladores y módulos.** NoMount Prism 1.36.12, Baseband Guard y NTSync integrados. RFKILL como módulo.

## Instalación / Installation

El ZIP incluye la imagen base. Extráela, parchéala con APatch Manager y pon la salida con el nombre `astra_apatch_patched.img` junto al ZIP antes de flashear en TWRP. Sigue los pasos del release para tu modelo y firmware. [Guía en español e inglés / Installation guide](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1)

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

## Créditos / Credits

Gracias a Samsung, WildKernels, Masahito Suzuki, jimsterino98, Bouteillepleine, maxsteeel, vc-teahouse, Elizabeth Figura, los equipos de BBR, APatch y KernelPatch, y Team Win. [Créditos por componente y por archivo / Component and file credits](https://github.com/Gaboxcore/Astra-Kernel-EZK1-BORE/releases/tag/ezk1-bore-apatch-r1#credits--créditos)
