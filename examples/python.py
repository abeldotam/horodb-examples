"""HoroDB API — standard library only.  HORODB_API_KEY=xxx python3 examples/python.py"""
import json
import os
import urllib.request

BASE = "https://horodb.net/v1"
KEY = os.environ.get("HORODB_API_KEY")
if not KEY:
    raise SystemExit("set HORODB_API_KEY")


def api(path: str):
    req = urllib.request.Request(
        BASE + path,
        headers={"X-API-Key": KEY, "Accept": "application/json"},
    )
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.loads(r.read())


if __name__ == "__main__":
    print("brands:", json.dumps(api("/brands?limit=5"))[:300])
    print("rolex:", json.dumps(api("/brands/rolex"))[:300])
    print("facets:", list(api("/models/facets").keys())[:10])
