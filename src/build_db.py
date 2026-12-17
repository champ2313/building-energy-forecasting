"""Create data/bdg2.duckdb from the raw CSV files (run after download_data.py).

    python src/build_db.py
"""
import os
from pathlib import Path

import duckdb

ROOT = Path(__file__).resolve().parents[1]

if __name__ == "__main__":
    os.chdir(ROOT)  # SQL file uses paths relative to the repo root
    con = duckdb.connect("data/bdg2.duckdb")
    con.execute((ROOT / "sql" / "01_load.sql").read_text())
    for table in ["buildings", "weather", "electricity"]:
        n = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
        print(f"{table:12s} {n:>12,d} rows")
    con.close()
