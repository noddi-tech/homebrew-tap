"""Point a formula at one release: set its version and every checksum.

Usage: python3 scripts/update_formula.py <formula> <tag>

Downloads each binary the formula names from this repository's release,
hashes it, and rewrites the sha256 line under its url. Standard library only.
"""

import hashlib
import pathlib
import re
import sys
import urllib.request

REPOSITORY = "noddi-tech/homebrew-cli"
TAG_PREFIX = "navio-cli-"
TARGETS = ("darwin-arm64", "darwin-x86_64", "linux-x86_64")


def sha256_of(url: str) -> str:
    digest = hashlib.sha256()
    with urllib.request.urlopen(url, timeout=120) as response:
        for chunk in iter(lambda: response.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main(formula: str, tag: str) -> None:
    if not tag.startswith(TAG_PREFIX):
        raise SystemExit(f"tag {tag!r} does not start with {TAG_PREFIX!r}")
    version = tag.removeprefix(TAG_PREFIX)
    path = pathlib.Path("Formula") / f"{formula}.rb"
    text = path.read_text()
    text, count = re.subn(
        r'^  version "[^"]*"$', f'  version "{version}"', text, flags=re.M
    )
    if count != 1:
        raise SystemExit(f"{path}: expected one version line, found {count}")
    for target in TARGETS:
        asset = f"{formula}-{version}-{target}"
        url = f"https://github.com/{REPOSITORY}/releases/download/{tag}/{asset}"
        checksum = sha256_of(url)
        pattern = (
            r'(url "[^"]*/' + re.escape(formula) + r"-#\{version\}-"
            + re.escape(target) + r'"\n\s*sha256 ")[0-9a-f]{64}(")'
        )
        text, count = re.subn(pattern, rf"\g<1>{checksum}\g<2>", text)
        if count != 1:
            raise SystemExit(f"{path}: expected one {target} url, found {count}")
        print(f"{asset}: {checksum}")
    path.write_text(text)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    main(sys.argv[1], sys.argv[2])
