#!/usr/bin/env bash
# =====================================================================
#  KAVERN – production build
#  Assembles everything that goes into the hosting web root (public_html)
#  into build/public_html and packages KAVERN-COMPLETE-DEPLOYMENT.zip.
#  The site is static (HTML/CSS/JS): no npm, no compilation, no database.
#  Run:  bash build.sh
# =====================================================================
set -euo pipefail
cd "$(dirname "$0")"

OUT=build
WEB=$OUT/package/website
rm -rf "$OUT"
mkdir -p "$WEB/images" "$OUT/package/docs"

# 1) Website files (web root)
cp index.html style.css script.js favicon.svg favicon.ico apple-touch-icon.png "$WEB/"
cp images/*.jpg "$WEB/images/"
cp deploy/.htaccess deploy/robots.txt deploy/sitemap.xml "$WEB/"

# 2) Verify that every local file referenced by HTML/JS exists
missing=0
for ref in $(grep -ohE '(src|href)="[^"#:]+"' index.html | sed -E 's/^(src|href)="//; s/"$//' | sort -u) \
           $(grep -ohE "images/[A-Za-z0-9._-]+" script.js | sort -u); do
  if [ ! -f "$WEB/$ref" ]; then echo "MISSING: $ref"; missing=1; fi
done
[ "$missing" -eq 0 ] || { echo "Build failed: missing files"; exit 1; }

# 3) No temporary hosting addresses may remain in production files
if grep -rqE "github\.io|localhost|127\.0\.0\.1" "$WEB" --include=*.html --include=*.js --include=*.css --include=*.xml --include=*.txt; then
  echo "Build failed: development address found"; exit 1
fi

# 4) The CSP hash in .htaccess must match the inline <script> in index.html
hash=$(python3 - <<'PY'
import re, hashlib, base64
s = open('index.html', encoding='utf8').read()
m = re.search(r'<script>(.*?)</script>', s, re.S)
print(base64.b64encode(hashlib.sha256(m.group(1).encode('utf8')).digest()).decode())
PY
)
grep -q "sha256-$hash" "$WEB/.htaccess" || { echo "Build failed: CSP hash in .htaccess does not match index.html (expected sha256-$hash)"; exit 1; }

# 5) Upload ZIP (contents go straight into public_html), docs, checksums
( cd "$WEB" && zip -qr -X ../kavern-website-upload.zip . )
cp KAVERN-HOSTING-INSTRUCTIONS.md "$OUT/package/"
cp deploy/README-DEPLOYMENT.md "$OUT/package/README.md"
cp README.md "$OUT/package/docs/IZMENE-SAJTA.md"
( cd "$OUT/package" && find website -type f -print0 | sort -z | xargs -0 sha256sum > docs/SHA256SUMS.txt )

( cd "$OUT/package" && zip -qr -X ../KAVERN-COMPLETE-DEPLOYMENT.zip . )
echo "OK: $(find "$WEB" -type f | wc -l) website files, $(du -sh "$WEB" | cut -f1) -> $OUT/KAVERN-COMPLETE-DEPLOYMENT.zip"
