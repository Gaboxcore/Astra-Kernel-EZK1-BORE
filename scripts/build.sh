#!/usr/bin/env bash
set -euo pipefail

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
source_dir="$repo/source"
out=${ASTRA_OUT:-"$repo/out"}
config="$repo/config/SM-S928B_EZK1_BORE.config"
jobs=${JOBS:-$(nproc)}

if [[ -n ${ASTRA_CLANG_BIN:-} ]]; then
    export PATH="$ASTRA_CLANG_BIN:$PATH"
fi
if ! command -v clang >/dev/null; then
    printf 'Clang is required. Set ASTRA_CLANG_BIN to the r487747c bin directory.\n' >&2
    exit 1
fi
if [[ ! -f "$source_dir/Makefile" ]]; then
    printf 'Prepare the sources with ./scripts/prepare-source.sh.\n' >&2
    exit 1
fi

mkdir -p "$out"
cp -- "$config" "$out/.config"
args=(-C "$source_dir" O="$out" ARCH=arm64 LLVM=1 LLVM_IAS=1
      LOCALVERSION= BUILD_NUMBER= GOOGLE_BRANCH=none KMI_GENERATION=11)
if [[ -n ${ASTRA_HOST_INCLUDE:-} ]]; then
    args+=("HOSTCFLAGS=-I$ASTRA_HOST_INCLUDE")
fi
if [[ -n ${ASTRA_HOST_LIB:-} ]]; then
    args+=("HOSTLDFLAGS=-L$ASTRA_HOST_LIB")
fi
make "${args[@]}" olddefconfig
grep -qx 'CONFIG_SCHED_BORE=y' "$out/.config"
grep -qx 'CONFIG_HZ=100' "$out/.config"
grep -qx 'CONFIG_RFKILL=m' "$out/.config"
for option in ZRAM ZSMALLOC ZRAM_MULTI_COMP ASTRA_ZRAM_ZSTD_DEFAULT ZRAM_RAMPLUS MODULE_SIG MODULE_SIG_PROTECT; do
    grep -qx "CONFIG_$option=y" "$out/.config"
done
grep -Fxq 'CONFIG_SYSTEM_TRUSTED_KEYS="certs/samsung-ezk1-gki.pem"' "$out/.config"
if grep -qE '^CONFIG_(MQ_IOSCHED_ADIOS|ASTRA_ADIOS_USERDATA_DEFAULT)=' "$out/.config"; then
    printf 'The configuration enables an unsupported I/O scheduler.\n' >&2
    exit 1
fi
release=$(make "${args[@]}" -s kernelrelease)
if [[ "$release" != 6.1.162-android14-11-abS928BXXS6EZK1 ]]; then
    printf 'Unexpected kernel release: %s\n' "$release" >&2
    exit 1
fi
make "${args[@]}" -j"$jobs" Image
printf 'ARM64 Image: %s\n' "$out/arch/arm64/boot/Image"
