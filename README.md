# dbt practice: incremental loads and backfill, rain readings (mentor demo)

Needs Docker Desktop (with Compose), Python 3.12 (the course pins 3.12; see `.python-version`) and Git. Everything runs on your laptop.

```bash
docker compose up -d --wait          # PostgreSQL 16 with the first two dates in raw
python3.12 -m venv .venv          # Windows: py -3.12 -m venv .venv
source .venv/bin/activate            # Windows: .venv\Scripts\activate
pip install -r requirements.txt
export DBT_PROFILES_DIR=.            # Windows PowerShell: $env:DBT_PROFILES_DIR="."
dbt debug                            # should end with "All checks passed!"
```

The story, one step at a time:

```bash
dbt build                                                          # 1. first build
docker compose exec db psql -U de -d bikes -f /raw/check.sql

docker compose exec db psql -U de -d bikes -f /raw/new_day_0304.sql       # 2. a new day arrives
dbt build
docker compose exec db psql -U de -d bikes -f /raw/check.sql

docker compose exec db psql -U de -d bikes -f /raw/correction_0302.sql  # 3. an old day is corrected
dbt build
docker compose exec db psql -U de -d bikes -f /raw/check.sql

dbt build --vars '{start_date: "2026-03-02", end_date: "2026-03-03"}'   # 4. backfill
docker compose exec db psql -U de -d bikes -f /raw/check.sql
```

On Windows PowerShell, write the `--vars` value in double quotes and escape the inner ones: `--vars "{start_date: \"...\", end_date: \"...\"}"`.

Start again from fresh data: `docker compose down -v`, then `docker compose up -d --wait`.
