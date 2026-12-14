#!/usr/bin/env python3
"""Check that a design studio HTML file is self-contained and its inline JS parses.

Usage: python3 check_studio.py studio.html [--max-kb 1024]
Exit 0 when clean, 1 when a check fails.
"""
import argparse
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

EXTERNAL = re.compile(
    r"""(?:src|href|srcset|poster|data)\s*=\s*["']\s*(?:https?:)?//"""
    r"""|url\(\s*["']?\s*(?:https?:)?//"""
    r"""|@import\s+(?:url\()?\s*["']?\s*(?:https?:)?//"""
    r"""|\bimport\s*\(?\s*["'](?:https?:)?//"""
    r"""|fetch\(\s*["'](?:https?:)?//""",
    re.IGNORECASE,
)
SCRIPT = re.compile(r"<script\b([^>]*)>(.*?)</script>", re.IGNORECASE | re.DOTALL)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("html", type=Path)
    parser.add_argument("--max-kb", type=int, default=1024)
    args = parser.parse_args()

    text = args.html.read_text(encoding="utf-8", errors="replace")
    failures = []

    size_kb = args.html.stat().st_size / 1024
    if size_kb > args.max_kb:
        failures.append(f"size {size_kb:.0f} KB is over {args.max_kb} KB; shrink embedded assets")

    for match in EXTERNAL.finditer(text):
        line = text.count("\n", 0, match.start()) + 1
        failures.append(f"line {line}: external URL `{match.group(0).strip()}`; inline it")

    node = shutil.which("node")
    scripts = [
        (".mjs" if re.search(r"type\s*=\s*[\"']module", attrs, re.I) else ".js", body)
        for attrs, body in SCRIPT.findall(text)
        if body.strip() and not re.search(r"type\s*=\s*[\"'](?!text/javascript|module)", attrs, re.I)
    ]
    if scripts and not node:
        failures.append("node not found; cannot syntax-check inline scripts")
    for index, (suffix, body) in enumerate(scripts if node else []):
        with tempfile.NamedTemporaryFile("w", suffix=suffix, delete=False) as handle:
            handle.write(body)
        result = subprocess.run([node, "--check", handle.name], capture_output=True, text=True)
        Path(handle.name).unlink(missing_ok=True)
        if result.returncode != 0:
            lines = result.stderr.strip().splitlines()
            error = next((line for line in lines if "Error" in line), lines[-1] if lines else "")
            failures.append(f"script {index + 1}: {error.strip()}")

    if failures:
        print("\n".join(f"FAIL {failure}" for failure in failures))
        return 1
    print(f"ok {args.html.name}: {size_kb:.0f} KB, {len(scripts)} inline scripts, no external URLs")
    return 0


if __name__ == "__main__":
    sys.exit(main())
