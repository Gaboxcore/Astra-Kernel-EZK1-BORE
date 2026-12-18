import re
import sys
from pathlib import Path


tree = Path(sys.argv[1])
for path, source in (
    ("fs/Kconfig", 'source "fs/nomount/Kconfig"'),
    ("security/Kconfig", 'source "security/baseband-guard/Kconfig"'),
):
    file = tree / path
    text = file.read_text()
    matches = list(re.finditer(r"(?m)^endmenu[ \t]*$", text))
    if not matches:
        raise SystemExit(f"No se encontró endmenu en {file}")
    index = matches[-1].start()
    text = f"{text[:index]}{source}\n{text[index:]}"
    if path == "security/Kconfig":
        kconfig_lsm = r'(?m)(^config LSM\n(?:(?!^config ).)*)'
        text, count = re.subn(
            kconfig_lsm,
            lambda match: re.sub(
                r'(?m)^(\s*default [^\n]*?)selinux(?!,baseband_guard)',
                r'\1selinux,baseband_guard',
                match[0],
            ),
            text,
            count=1,
            flags=re.S,
        )
        if count != 1:
            raise SystemExit(f"No se encontró CONFIG_LSM en {file}")
    file.write_text(text)
