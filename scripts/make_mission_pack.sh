#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CLIENT="${1:-Client}"
TAG="${2:-$(date +%Y%m%d)}"
SAFE=$(echo "${CLIENT}_${TAG}" | tr -cd 'A-Za-z0-9._-' | tr ' ' '_')
OUT="$ROOT/out/mission_${SAFE}"
mkdir -p "$OUT"
cp -a "$ROOT/templates/." "$OUT/"
cp -a "$ROOT/checklists/." "$OUT/checklists/"
# stamp
{
  echo "Mission: $CLIENT"
  echo "Tag: $TAG"
  echo "Generated: $(date -Iseconds)"
} > "$OUT/MISSION_META.txt"
mkdir -p "$ROOT/out"
( cd "$ROOT/out" && zip -qr "mission_${SAFE}.zip" "mission_${SAFE}" )
echo "[+] $ROOT/out/mission_${SAFE}.zip"
