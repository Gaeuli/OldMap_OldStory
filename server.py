import sqlite3
from pathlib import Path

from fastapi import FastAPI

app = FastAPI()
SQL_FILE = Path(__file__).parent / "data" / "places.sql"


@app.get("/api/places")
def get_places():
    db = sqlite3.connect(":memory:")
    db.row_factory = sqlite3.Row
    db.executescript(SQL_FILE.read_text(encoding="utf-8"))
    rows = db.execute("SELECT * FROM places ORDER BY id").fetchall()
    db.close()
    return [dict(row) for row in rows]