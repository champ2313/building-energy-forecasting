"""Download the Building Data Genome 2 (BDG2) files this project uses.

Run from the repository root:
    python src/download_data.py

Files land in data/raw/ (ignored by Git). About 200 MB in total.
Data source: Miller et al. (2020), The Building Data Genome Project 2,
https://github.com/buds-lab/building-data-genome-project-2 (CC BY 4.0).
"""
from pathlib import Path

import requests

BASE = "https://media.githubusercontent.com/media/buds-lab/building-data-genome-project-2/master/data"
FILES = {
    "metadata.csv": f"{BASE}/metadata/metadata.csv",
    "weather.csv": f"{BASE}/weather/weather.csv",
    "electricity_cleaned.csv": f"{BASE}/meters/cleaned/electricity_cleaned.csv",
}
RAW_DIR = Path(__file__).resolve().parents[1] / "data" / "raw"


def download(name: str, url: str) -> None:
    target = RAW_DIR / name
    if target.exists() and target.stat().st_size > 1_000:
        print(f"  {name}: already downloaded, skipping")
        return
    print(f"  {name}: downloading ...")
    with requests.get(url, stream=True, timeout=60) as r:
        r.raise_for_status()
        with open(target, "wb") as f:
            for chunk in r.iter_content(chunk_size=1 << 20):
                f.write(chunk)
    # A tiny file means we got a Git LFS pointer instead of the data.
    if target.stat().st_size < 1_000:
        target.unlink()
        raise RuntimeError(f"{name} looks like a Git LFS pointer, not data. See data/README.md.")
    print(f"  {name}: {target.stat().st_size / 1e6:.0f} MB")


if __name__ == "__main__":
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    print("Downloading BDG2 files to", RAW_DIR)
    for name, url in FILES.items():
        download(name, url)
    print("Done.")
