#!/bin/sh
# The tracker reads and writes price_history.db, tracker.log and products.json relative to the
# current directory, so run it from /data (a volume) and link the watchlist in from the image.
set -e
cd /data
[ -f products.json ] || cp /app/products.json products.json
exec python /app/tracker.py "$@"
