#!/usr/bin/env python3
"""Set the version and checksums in Formula/forgetmenot.rb from a release.

usage: update_formula.py <version>
"""
import re
import sys
import urllib.request
from pathlib import Path

REPO = "tcooper-uk/forgetmenot"
TARGETS = {
    "on_macos": "aarch64-apple-darwin",
    "on_linux": "x86_64-unknown-linux-gnu",
}
FORMULA = Path(__file__).resolve().parents[2] / "Formula" / "forgetmenot.rb"


def checksum(version: str, target: str) -> str:
    url = (
        f"https://github.com/{REPO}/releases/download/v{version}"
        f"/fmn-v{version}-{target}.tar.gz.sha256"
    )
    with urllib.request.urlopen(url) as response:
        text = response.read().decode()
    digest = text.split()[0]
    if not re.fullmatch(r"[0-9a-f]{64}", digest):
        sys.exit(f"update_formula: bad checksum in {url}")
    return digest


def main() -> None:
    if len(sys.argv) != 2 or not re.fullmatch(r"\d+\.\d+\.\d+", sys.argv[1]):
        sys.exit(__doc__)
    version = sys.argv[1]
    text = FORMULA.read_text()

    text, count = re.subn(r'(?m)^(  version ")[^"]*(")', rf"\g<1>{version}\2", text)
    if count != 1:
        sys.exit("update_formula: version line not found")

    for block, target in TARGETS.items():
        digest = checksum(version, target)
        pattern = rf'(  {block} do\n.*?    sha256 ")[^"]*(")'
        text, count = re.subn(pattern, rf"\g<1>{digest}\2", text, count=1, flags=re.S)
        if count != 1:
            sys.exit(f"update_formula: sha256 not found in {block}")

    FORMULA.write_text(text)


if __name__ == "__main__":
    main()
