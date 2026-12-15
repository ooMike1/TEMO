#!/usr/bin/env python3
"""Tell the IndexNow search engines (Bing, Yandex, Naver, Seznam...) which pages the site has."""

import json
import re
import urllib.request
from pathlib import Path
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parents[2]
SITE_URL = re.search(r"^url:\s*\"?([^\"\n]+?)/?\"?$", (ROOT / "CITATION.cff").read_text(), re.M).group(1)
KEY = next(p.stem for p in (ROOT / ".github/site").glob("*.txt") if re.fullmatch(r"[0-9a-f]{32}", p.stem))

with urllib.request.urlopen(f"{SITE_URL}/sitemap.xml", timeout=30) as r:
    urls = re.findall(r"<loc>([^<]+)</loc>", r.read().decode())

body = {"host": urlparse(SITE_URL).netloc, "key": KEY, "keyLocation": f"{SITE_URL}/{KEY}.txt", "urlList": urls}
req = urllib.request.Request(
    "https://api.indexnow.org/indexnow",
    data=json.dumps(body).encode(),
    headers={"Content-Type": "application/json; charset=utf-8"},
)
with urllib.request.urlopen(req, timeout=30) as r:
    print(f"IndexNow answered {r.status} for {len(urls)} pages")
