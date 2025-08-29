#!/usr/bin/env bash
set -euo pipefail

# Always run from repo root
ROOT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )/.." && pwd )"
cd "$ROOT_DIR"

# (default = planet)
AREA="${1:-planet}"

echo "[1/3] Applying defaults for $AREA"
cp ".env.$AREA" .env 2>/dev/null || cp ".env.planet" .env

echo "[2/3] Downloading $AREA extract"
make download area="$AREA"

echo "[3/3] Running OpenMapTiles quickstart for $AREA"
./quickstart.sh "$AREA"

# Archive result with date
# OUT="./data/${AREA}-$(date +%Y%m%d).mbtiles"
# if [ -f ./data/tiles.mbtiles ]; then
#     mv ./data/tiles.mbtiles "$OUT"
#     echo "Build complete"
#     echo "Output MBTiles: $OUT"
# else
#     echo "No MBTiles file found! Something went wrong."
#     exit 1
# fi
