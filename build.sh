#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
for n in 00 01 02 03 04 05 06 07 08; do
  test -f "site.part-$n" || { echo "Falta site.part-$n" >&2; exit 1; }
done
archive=$(mktemp)
trap 'rm -f "$archive"' EXIT
cat site.part-00 site.part-01 site.part-02 site.part-03 site.part-04 site.part-05 site.part-06 site.part-07 site.part-08 > "$archive"
printf "%s  %s\n" "0fae0ee18688d9413bdee034d763ee6905fce34bbacde15e0f913b0cd38a13bd" "$archive" | sha256sum -c -
rm -rf dist
mkdir -p dist
if command -v unzip >/dev/null 2>&1; then
  unzip -q "$archive" -d dist
else
  python3 -m zipfile -e "$archive" dist
fi
test -s dist/index.html
echo "Homenagem pronta para publicação: dist/index.html"
