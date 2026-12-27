#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo"

if command -v skills-ref >/dev/null 2>&1; then
  validator=(skills-ref)
elif command -v uvx >/dev/null 2>&1; then
  validator=(uvx --from 'git+https://github.com/agentskills/agentskills.git#subdirectory=skills-ref' skills-ref)
else
  printf 'error: install uv or skills-ref\n' >&2
  exit 1
fi

# skills-ref rejects every field outside the Agent Skills specification. Check the
# optional disable-model-invocation boolean here, then validate a copy without it.
staging="$(mktemp -d)"
trap 'rm -rf "$staging"' EXIT
cp -R skills "$staging/skills"

strip_invocation_field() {
  awk '
    NR == 1 && /^---$/ { frontmatter = 1; print; next }
    frontmatter && /^---$/ { frontmatter = 0 }
    frontmatter && /^disable-model-invocation[[:space:]]*:/ {
      if (seen++ || $0 !~ /^disable-model-invocation: (true|false)[[:space:]]*$/) {
        printf "error: %s:%d: disable-model-invocation must appear once, as true or false\n", FILENAME, NR > "/dev/stderr"
        exit 1
      }
      next
    }
    { print }
  ' "$1"
}

count=0
while IFS= read -r -d '' skill_file; do
  strip_invocation_field "$skill_file" >"$staging/$skill_file"
  (cd "$staging" && "${validator[@]}" validate "$(dirname "$skill_file")")
  count=$((count + 1))
done < <(find skills -mindepth 2 -maxdepth 2 -name SKILL.md -print0 | sort -z)

test "$count" -gt 0
node --check skills/skill-cleaner/scripts/skill-cleaner.mjs
python3 - <<'PY'
import ast
from pathlib import Path

for path in (
    Path("skills/article-explainer/scripts/embed-fonts.py"),
    Path("skills/chatgpt-imagegen/scripts/generate_image.py"),
    Path("skills/collaborative-design-studio/scripts/check_studio.py"),
    Path("skills/gemini-tts/scripts/generate_tts.py"),
    Path("skills/gemini-tts/scripts/test_generate_tts.py"),
):
    ast.parse(path.read_text(encoding="utf-8"), filename=str(path))
PY

PYTHONDONTWRITEBYTECODE=1 python3 skills/gemini-tts/scripts/test_generate_tts.py

if grep -RIEna '(/Users/[^/[:space:]]+|/home/[^/[:space:]]+|/var/folders/[^[:space:]]+|[A-Za-z]:\\Users\\)' skills; then
  printf 'error: personal absolute path found\n' >&2
  exit 1
fi

bad_dir="$(find skills -type d \( -name node_modules -o -name .venv -o -name __pycache__ -o -name artifacts \) -print -quit)"
if [[ -n "$bad_dir" ]]; then
  printf 'error: generated directory found: %s\n' "$bad_dir" >&2
  exit 1
fi

printf 'checked %s skills\n' "$count"
