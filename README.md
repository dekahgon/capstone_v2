# Capstone: São Paulo multiplex transport network

Minerva University capstone project. It builds a multiplex network of São Paulo's
public transport (bus, metro, train) on top of the city's street network, and
analyses it alongside demographic data.

## Folder structure

| Folder | Contents |
|---|---|
| `cs part/0 data/` | Raw inputs: GTFS feeds, IBGE/state shapefiles, GeoPackages, demographic data |
| `cs part/1 calculations for metro network/` | R scripts that build population-density and income hexagons |
| `cs part/2 coding/` | Python notebooks: NYC tests, Pinheiros prototype, whole-city multiplex (`multiplex trials/all_sp`) |
| `cs part/3 images and results/` | Exported figures |
| `research/` | Obsidian vault with research notes |
| `papers/` | Reference papers (kept for personal study; not for redistribution) |

## Setup

```bash
cd "cs part"
python -m venv .venv
source .venv/bin/activate
pip install -r ../requirements.txt
```

### API keys

The interactive maps use CARTO basemaps, which need an API key.

1. Copy `.env.example` to `.env` (in the repository root).
2. Put your key in it: `CARTO_API_KEY=...`

`.env` is ignored by git, so the key never gets uploaded. Notebooks read it with:

```python
import os
from dotenv import load_dotenv, find_dotenv
load_dotenv(find_dotenv(usecwd=True))
CARTO_KEY = os.environ["CARTO_API_KEY"]
```

## Files not in the repository

These are left out on purpose (see `.gitignore`):

- **Street networks and caches** (`*.graphml`, `*.pkl`, `cache/`): too large for GitHub.
  Rebuild them by running the notebooks in `cs part/2 coding/multiplex trials/all_sp/`
  in order (`1_` → `2_` → `3_`).
- **QGIS projects** (`*.qgz`) and the **Pinheiros HTML map**: they store the CARTO key
  inside their basemap URLs.
- **The whole-city HTML map**: regenerate it with the last cell of `3_SP_buildMultiplex.ipynb`.

## Data sources

- Municipal boundaries: IBGE, via the [`geobr`](https://github.com/ipeaGIT/geobr) package
- Street network: OpenStreetMap, via [`OSMnx`](https://osmnx.readthedocs.io/)
- Public transport: SPTrans GTFS feed
