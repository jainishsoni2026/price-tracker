# AGENTS.md

Guidance for AI agents (and humans) working in this repo.

## What this is
Python tool that watches Canadian retailers for price drops on Apple hardware and 5K monitors. Playwright scrapes pages, SQLite stores history, alerts fire on new all-time lows (macOS notification, optional Notion log).

## Layout
- `tracker.py` main run. `add_product.py` add, list or remove watchlist entries. `products.json` the watchlist. `test_refurb.py` checks.
- Runtime files (gitignored): `price_history.db`, `tracker.log`, `cron.log`. All paths are relative to the current directory.

## Commands
```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt && playwright install chromium
cp .env.example .env            # optional: Notion logging
python tracker.py               # one run
python add_product.py --list
```
Docker: `docker compose up -d` runs it every 12 hours with data kept in the `tracker-data` volume. Cron alternative: `schedules/crontab.example`.

## Rules
- Verified retailers only. Never add marketplace sellers, Facebook Marketplace, Kijiji or Craigslist.
- Respect each retailer's status in the README (some scrapers are paused or broken because of bot detection). Do not add bypasses.
- `.env` holds `NOTION_TOKEN` and `NOTION_DATABASE_ID`. Never commit it. See `SECURITY.md`.
- macOS notifications use `osascript`, so in Docker or Linux only the log and Notion output work.
- Keep scraping polite: no parallel hammering, keep the existing delays and deadlines.
