# setup_db.py
import sqlite3

conn = sqlite3.connect("database.db")
conn.execute("""
CREATE TABLE todos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL
)
""")
conn.close()
