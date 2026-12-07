#!/usr/bin/env bash
# Makes an Eclipse tree with every patch applied as its own commit, ready to edit.
# Usage: scripts/setup.sh [directory]   (default: ./eclipse)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="${1:-$ROOT/eclipse}"
COMMIT="$(tr -d '[:space:]' < "$ROOT/ECLIPSE_COMMIT")"

if [ ! -d "$DIR/.git" ]; then
  git clone https://git.eclipse.menu/EclipseMenu/EclipseMenu.git "$DIR"
fi
cd "$DIR"
git fetch --quiet origin || true
git -c advice.detachedHead=false checkout --quiet "$COMMIT"
git checkout --quiet -B jade
# the committer identity is only needed locally; the patches keep their own authors
git -c user.name="eclipse-jade" -c user.email="eclipse-jade@localhost" am --quiet "$ROOT"/patches/*.patch
echo "Ready: $DIR (branch 'jade', $(git rev-list --count "$COMMIT"..HEAD) patches on top of ${COMMIT:0:10})"
