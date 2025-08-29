# Quick Run Script

This script automates the download of the extract for a given area and runs the OpenMapTiles `quickstart.sh` script.  

---

## Usage

Run the script from the repository root:

```bash
./scripts/build-tiles.sh [area]
```

- If no area is provided, it defaults to planet.

- If an area is provided (e.g. albania), it builds tiles for that region.

The resulting MBTiles file is created at:

```bash
./data/tiles.mbtiles
```

## Environment

The script expects an environment file for configuration:

- `.env.planet` : defaults for full planet builds (e.g. MIN_ZOOM=0, MAX_ZOOM=14, DIFF_MODE=true).

- `.env.<area>` : optional overrides for specific areas

If no `.env.<area>` file is found, the script will fall back to `.env.planet`.


## Troubleshooting

Som env variables can be adjusted depending on the issue faced during the runs:

- `MAX_PARALLEL_PSQL` : can be decreased to suit our machine resource.
- `COPY_CONCURRENCY`: decrease this if you encounter memory or CPU pressure.
- `DIFF_MODE` : set to false for quick test runs where diff updates are not required.