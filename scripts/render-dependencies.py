#!/usr/bin/env python3
"""Render the checked-in SDK and reference-site dependency inventory."""
from configparser import ConfigParser
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]

def read(path):
    return (root / path).read_text(encoding="utf-8")

def section(name, rows):
    print(f"\n## {name}\n")
    for row in rows:
        print(f"- `{row}`")

settings = ConfigParser(interpolation=None)
settings.read_string(read("settings.ini"))
sdk = settings["DEFAULT"]
print("""# Dependencies

The package and developer dependencies are intentionally separate. Regenerate
this page offline from the repository root:

```sh
python3 scripts/render-dependencies.py > docs/architecture/dependencies.md
```

`setup.py` reads runtime metadata from `settings.ini`.
`requirements-dev.txt` pins the Python 3.12 smoke/test environment, including
transitive packages. Its urllib3 pin intentionally differs from the package
pin. The legacy notebook toolchain is separate from these pins. The Ruby
reference-site inventory comes from `docs/Gemfile` and `docs/Gemfile.lock`.
Gortex is a navigation tool and is not an SDK dependency.""")
section("SDK package metadata", [f"Python >= {sdk['min_python']} (declared floor)", *sdk["requirements"].split()])
section("Python 3.12 development and test pins", [
    line.strip() for line in read("requirements-dev.txt").splitlines()
    if line.strip() and not line.lstrip().startswith("#")
])
gemfile = read("docs/Gemfile")
section("Reference-site direct Ruby dependencies", [
    line.strip() for line in gemfile.splitlines() if re.match(r"\s*gem\s", line)
])
lock = read("docs/Gemfile.lock")
specs = lock.split("  specs:\n", 1)[1].split("\nPLATFORMS\n", 1)[0]
bundler = lock.split("\nBUNDLED WITH\n", 1)[1].strip()
section("Reference-site Ruby lockfile", [
    f"Bundler {bundler}",
    *re.findall(r"^ {4}(\S+ \([^\n]+\))$", specs, re.MULTILINE),
])
