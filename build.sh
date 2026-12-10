#!/bin/sh
# Build the flashable module ZIP from src/ plus the release documents at the
# project root. Usage: ./build.sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SRC="$ROOT/src"
[ -d "$SRC" ] || { echo "Missing source directory: $SRC" >&2; exit 1; }

VERSION=$(awk -F= '$1=="version"{print $2; exit}' "$SRC/module.prop")
VERSION_CODE=$(awk -F= '$1=="versionCode"{print $2; exit}' "$SRC/module.prop")
case "$VERSION" in v[0-9]*) ;; *) echo "Invalid version in module.prop: $VERSION" >&2; exit 1 ;; esac
case "$VERSION_CODE" in ''|*[!0-9]*) echo "Invalid versionCode in module.prop" >&2; exit 1 ;; esac

OUT="$ROOT/EXTREME_PERFORMANCE-$VERSION.zip"
STAGE=$(mktemp -d "${TMPDIR:-/tmp}/extreme_performance_build.XXXXXX" 2>/dev/null) || STAGE=$(mktemp -d "$ROOT/.build.XXXXXX")
trap 'rm -rf "$STAGE"' EXIT HUP INT TERM

cp -a "$SRC"/. "$STAGE"/
for doc in README.md changelog.md GITHUB_RELEASE.md update.json; do
  [ -f "$ROOT/$doc" ] && cp "$ROOT/$doc" "$STAGE/$doc"
done

# Normalize permissions: data files are 0644, entry points are executable.
find "$STAGE" -type d -exec chmod 0755 {} +
find "$STAGE" -type f -exec chmod 0644 {} +
chmod 0755 "$STAGE"/*.sh "$STAGE"/engine/*.sh "$STAGE"/tests/*.sh 2>/dev/null || true
chmod 0755 "$STAGE/META-INF/com/google/android/update-binary"

rm -f "$OUT"
(cd "$STAGE" && zip -X -q -r "$OUT" .)
unzip -t "$OUT" >/dev/null
echo "Built: $OUT"
echo "Version: $VERSION (versionCode $VERSION_CODE)"
echo "Size: $(wc -c < "$OUT") bytes"
if command -v sha256sum >/dev/null 2>&1; then
  echo "SHA-256: $(sha256sum "$OUT" | awk '{print $1}')"
fi
