#!/usr/bin/env bash
# Fan out footage/1.mp4 .. 11.mp4 from testing/footage/ into each case folder.
set -euo pipefail
cd "$(dirname "$0")"
count=0
for f in footage/*.mp4; do
  [ -e "$f" ] || { echo "No mp4s in testing/footage/ yet."; exit 1; }
  for c in 1-legacy 2-cinetic-v3 3-absorbed; do
    dest="$c/$f"
    rm -f "$dest"
    ln "$f" "$dest" 2>/dev/null || cp "$f" "$dest"
  done
  count=$((count+1))
done
echo "Distributed $count clip(s) to all 3 case folders."
