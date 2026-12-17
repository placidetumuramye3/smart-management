<<<<<<< HEAD
"""Compatibility entrypoint for the legacy backend database helper."""

import runpy
from pathlib import Path

if __name__ == "__main__":
    backend_main = Path(__file__).resolve().parent / "backend-app" / "main.py"
    runpy.run_path(str(backend_main), run_name="__main__")
=======
import psycopg2
from dotenv import load_dotenv
import os

# Load environment variables from .env
load_dotenv()

# Fetch variables
DATABASE_URL = os.getenv("DATABASE_URL")

# Connect to the database
connection = psycopg2.connect()
>>>>>>> febc161c2a99df987ac25250d3739c2c711148b6
