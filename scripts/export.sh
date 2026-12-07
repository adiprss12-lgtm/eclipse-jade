#!/usr/bin/env bash
# Writes the commits on top of ECLIPSE_COMMIT back out as patches/NNNN-*.patch (one per commit).
# Usage: scripts/export.sh [directory]   (default: ./eclipse)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="${1:-$ROOT/eclipse}"
COMMIT="$(tr -d '[:space:]' < "$ROOT/ECLIPSE_COMMIT")"

if [ -n "$(git -C "$DIR" status --porcelain)" ]; then
  echo "$DIR has uncommitted changes; commit them first." >&2
  exit 1
fi
rm -f "$ROOT"/patches/*.patch
mkdir -p "$ROOT/patches"
git -C "$DIR" format-patch --quiet --zero-commit --no-signature -o "$ROOT/patches" "$COMMIT..HEAD"
ls "$ROOT/patches"

# check that the series applies to a clean checkout, the way CI applies it
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git -C "$DIR" worktree add --quiet --detach "$TMP/check" "$COMMIT"
for patch in "$ROOT"/patches/*.patch; do
  git -C "$TMP/check" apply --whitespace=nowarn "$patch" || { echo "FAILED: $(basename "$patch")" >&2; git -C "$DIR" worktree remove --force "$TMP/check"; exit 1; }
done
git -C "$DIR" worktree remove --force "$TMP/check"
echo "All $(ls "$ROOT"/patches/*.patch | wc -l) patches apply cleanly to ${COMMIT:0:10}."
