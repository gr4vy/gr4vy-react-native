#!/usr/bin/env bash
# Prints the CHANGELOG.md section for a version, without its heading.
# Fails if the section is missing or has no list item.
set -euo pipefail
VERSION=${1:?usage: scripts/changelog-section.sh <version>}
SECTION=$(awk -v v="$VERSION" '
  /^## / { on = ($2 == v); next }
  on { print }
' CHANGELOG.md | sed -e '/./,$!d' | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}')
if ! grep -q '^- ' <<<"$SECTION"; then
  echo "::error::CHANGELOG.md has no entries for $VERSION. Add a '## $VERSION - <date>' section with list items under Breaking changes, Added, Changed or Fixed." >&2
  exit 1
fi
printf '%s\n' "$SECTION"
