#!/bin/bash
# Download and process the free-license sample photos used by this mockup.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)/photos"
mkdir -p "$DIR"
UA="SparkMockup/1.0 (sample site photos; Pexels)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -sL -A "$UA" --fail -o "$tmp/hero.jpg" "https://images.pexels.com/photos/34938442/pexels-photo-34938442.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-2.jpg" "https://images.pexels.com/photos/8486972/pexels-photo-8486972.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-3.jpg" "https://images.pexels.com/photos/1381928/pexels-photo-1381928.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-4.jpg" "https://images.pexels.com/photos/6957081/pexels-photo-6957081.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-5.jpg" "https://images.pexels.com/photos/6419128/pexels-photo-6419128.jpeg?auto=compress&cs=tinysrgb&w=1600"
curl -sL -A "$UA" --fail -o "$tmp/photo-6.jpg" "https://images.pexels.com/photos/7859953/pexels-photo-7859953.jpeg?auto=compress&cs=tinysrgb&w=1600"

python3 - "$tmp" "$DIR" << 'PY'
import sys
from pathlib import Path
from PIL import Image
src, dst = Path(sys.argv[1]), Path(sys.argv[2])

def save(im, path, max_w, quality):
    im = im.convert("RGB")
    w, h = im.size
    if w > max_w:
        im = im.resize((max_w, int(round(h * max_w / w))), Image.Resampling.LANCZOS)
    im.save(path, "JPEG", quality=quality, optimize=True, progressive=True)

save(Image.open(src / "hero.jpg"), dst / "hero.jpg", 1600, 80)
save(Image.open(src / "photo-2.jpg"), dst / "photo-2.jpg", 1400, 78)
save(Image.open(src / "photo-3.jpg"), dst / "photo-3.jpg", 1400, 78)
save(Image.open(src / "photo-4.jpg"), dst / "photo-4.jpg", 1400, 78)
save(Image.open(src / "photo-5.jpg"), dst / "photo-5.jpg", 1400, 78)
save(Image.open(src / "photo-6.jpg"), dst / "photo-6.jpg", 1400, 78)
print("photos ready in", dst)
PY
