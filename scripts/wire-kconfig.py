import re
import sys
from pathlib import Path


file = Path(sys.argv[1]) / "security/Kconfig"
text = file.read_text()
menus = list(re.finditer(r"(?m)^endmenu[ \t]*$", text))
if not menus:
    raise SystemExit(f"No se encontró endmenu en {file}")
index = menus[-1].start()
text = f'{text[:index]}source "security/baseband-guard/Kconfig"\n{text[index:]}'
text, count = re.subn(
    r"(?ms)(^config LSM\n(?:(?!^config ).)*)",
    lambda match: re.sub(
        r"(?m)^(\s*default [^\n]*?)selinux(?!,baseband_guard)",
        r"\1selinux,baseband_guard",
        match[0],
    ),
    text,
    count=1,
)
if count != 1:
    raise SystemExit(f"No se encontró CONFIG_LSM en {file}")
file.write_text(text)
