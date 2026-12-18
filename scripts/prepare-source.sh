#!/usr/bin/env bash
set -euo pipefail

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
source_dir="$repo/source"
base_commit=d4f51dbc66e834d38ed59916b5bd9a6c5edbf25c
patch_dir="$repo/patches"

if [[ -e "$source_dir" ]]; then
    printf 'Ya existe %s. Usa ese árbol o muévelo antes de preparar otro.\n' "$source_dir" >&2
    exit 1
fi

mkdir -p "$repo/.cache"
archive=${ASTRA_BASE_ARCHIVE:-"$repo/.cache/samsung-$base_commit.tar.gz"}
stage=$(mktemp -d "$repo/.cache/source.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT
if [[ -n ${ASTRA_BASE_TREE:-} ]]; then
    commit=$(git -C "$ASTRA_BASE_TREE" rev-parse HEAD)
    if [[ "$commit" != "$base_commit" ]]; then
        printf 'La revisión de ASTRA_BASE_TREE no coincide con la base fijada.\n' >&2
        exit 1
    fi
    git -C "$ASTRA_BASE_TREE" archive HEAD:kernel_platform/common | tar -xf - -C "$stage"
else
    if [[ ! -s "$archive" ]]; then
        if [[ -n ${ASTRA_BASE_ARCHIVE:-} ]]; then
            printf 'No se encontró el archivo indicado por ASTRA_BASE_ARCHIVE.\n' >&2
            exit 1
        fi
        curl --fail --location --retry 2 \
            "https://codeload.github.com/WildKernels/Samsung_Kernels/tar.gz/$base_commit" \
            -o "$archive.part"
        mv -- "$archive.part" "$archive"
    fi
    prefix="Samsung_Kernels-$base_commit"
    tar -xzf "$archive" -C "$stage" --strip-components=3 --wildcards \
        "$prefix/kernel_platform/common/*"
fi
test -f "$stage/Makefile"
cp -- "$repo/config/abi_symbollist.raw" "$stage/abi_symbollist.raw"
cp -a -- "$repo/vendor/samsung-ezk1-common/." "$stage/"

while IFS= read -r name; do
    printf 'Aplicando %s\n' "$name"
    patch --directory="$stage" -p1 --forward --batch --no-backup-if-mismatch < "$patch_dir/$name"
done < "$patch_dir/series"

# Retain the alarm timer adjustment from the S928B WildKernels build.
sed -i 's/pm_wakeup_event(dev, 2 \* MSEC_PER_SEC);/pm_wakeup_event(dev, ktime_to_ms(min) + 1);/' \
    "$stage/kernel/time/alarmtimer.c"

cp -a -- "$repo/vendor/nomount" "$stage/fs/nomount"
cp -a -- "$repo/vendor/baseband-guard" "$stage/security/baseband-guard"
printf '\nobj-$(CONFIG_NOMOUNT) += nomount/\n' >> "$stage/fs/Makefile"
printf '\nobj-$(CONFIG_BBG) += baseband-guard/\n' >> "$stage/security/Makefile"
python3 "$repo/scripts/wire-kconfig.py" "$stage"

# The tested Astra image exported the full kernel symbol set.
# This file is the GKI export allowlist, distinct from the module-signature settings.
rm -f -- "$stage/android/abi_gki_protected_exports_aarch64"
mv -- "$stage" "$source_dir"
trap - EXIT
printf 'Fuentes preparadas en %s\n' "$source_dir"
